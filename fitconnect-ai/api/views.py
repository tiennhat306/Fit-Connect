from rest_framework.decorators import api_view
from rest_framework.response import Response
from rest_framework import status
from .ai_recommender import workout_recommender, friend_recommender
import logging

logger = logging.getLogger(__name__)

@api_view(['POST'])
def recommend_plan(request):
    """
    AI recommendation endpoint for workout plans
    Request body:
    {
        "userId": 1,
        "workoutTypes": [1, 2, 3],
        "goals": [102, 103],
        "equipment": [28, 13],
        "difficulty": 98,
        "ageGroups": ["Adults", "Teens"]
    }
    """
    try:
        # Validate required fields
        required_fields = ['userId', 'workoutTypes', 'goals', 'equipment', 'difficulty', 'ageGroups']
        for field in required_fields:
            if field not in request.data:
                return Response({
                    'success': False,
                    'message': f'Missing required field: {field}',
                    'planIds': []
                }, status=status.HTTP_400_BAD_REQUEST)
        
        # Extract user preferences
        user_preferences = {
            'userId': request.data['userId'],
            'workoutTypes': request.data['workoutTypes'],
            'goals': request.data['goals'],
            'equipment': request.data['equipment'],
            'difficulty': request.data['difficulty'],
            'ageGroups': request.data['ageGroups']
        }
        
        # Get recommendations from AI model
        recommended_plan_ids = workout_recommender.recommend_plans(user_preferences, top_k=10)
        
        logger.info(f"User {user_preferences['userId']} received {len(recommended_plan_ids)} workout plan recommendations")
        
        return Response({
            'success': True,
            'message': 'Workout plan recommendations generated successfully',
            'planIds': recommended_plan_ids,
            'userPreferences': user_preferences
        }, status=status.HTTP_200_OK)
        
    except Exception as e:
        logger.error(f"Error in recommend_plan: {str(e)}")
        return Response({
            'success': False,
            'message': f'Internal server error: {str(e)}',
            'planIds': []
        }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

@api_view(['POST'])
def recommend_friend(request):
    """
    AI recommendation endpoint for workout friends
    Request body:
    {
        "userId": 1,
        "limit": 5,  // optional, default: 5
        "offset": 0  // optional, default: 0
    }
    """
    try:
        # Validate required fields
        if 'userId' not in request.data:
            return Response({
                'success': False,
                'message': 'Missing required field: userId',
                'friendIds': []
            }, status=status.HTTP_400_BAD_REQUEST)
        
        user_id = request.data['userId']
        
        # Validate user_id is integer
        try:
            user_id = int(user_id)
        except (ValueError, TypeError):
            return Response({
                'success': False,
                'message': 'userId must be a valid integer',
                'friendIds': []
            }, status=status.HTTP_400_BAD_REQUEST)
        
        # Get pagination parameters with defaults
        limit = request.data.get('limit', 5)
        offset = request.data.get('offset', 0)
        
        # Validate pagination parameters
        try:
            limit = int(limit)
            offset = int(offset)
        except (ValueError, TypeError):
            return Response({
                'success': False,
                'message': 'limit and offset must be valid integers',
                'friendIds': []
            }, status=status.HTTP_400_BAD_REQUEST)
        
        # Validate limit and offset ranges
        if limit <= 0 or limit > 50:
            return Response({
                'success': False,
                'message': 'limit must be between 1 and 50',
                'friendIds': []
            }, status=status.HTTP_400_BAD_REQUEST)
        
        if offset < 0:
            return Response({
                'success': False,
                'message': 'offset must be non-negative',
                'friendIds': []
            }, status=status.HTTP_400_BAD_REQUEST)
        
        # Get friend recommendations from AI model with pagination
        # First get more recommendations than needed to handle offset
        total_recommendations_needed = offset + limit
        recommended_friend_ids = friend_recommender.recommend_friends(user_id, top_k=total_recommendations_needed)
        
        # Apply pagination
        paginated_friend_ids = recommended_friend_ids[offset:offset + limit]
        
        logger.info(f"User {user_id} received {len(paginated_friend_ids)} friend recommendations (offset: {offset}, limit: {limit})")
        
        return Response({
            'success': True,
            'message': 'Friend recommendations generated successfully',
            'friendIds': paginated_friend_ids,
            'userId': user_id,
            'pagination': {
                'offset': offset,
                'limit': limit,
                'total_available': len(recommended_friend_ids),
                'returned_count': len(paginated_friend_ids)
            }
        }, status=status.HTTP_200_OK)
        
    except Exception as e:
        logger.error(f"Error in recommend_friend: {str(e)}")
        return Response({
            'success': False,
            'message': f'Internal server error: {str(e)}',
            'friendIds': []
        }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)

@api_view(['GET'])
def health_check(request):
    """Health check endpoint for AI models"""
    try:
        # Check workout recommender
        workout_model_loaded = workout_recommender.model is not None and workout_recommender.data is not None
        workout_data_size = len(workout_recommender.data['original_df']) if workout_recommender.data else 0
        
        # Check friend recommender
        friend_model_loaded = friend_recommender.user_embeddings is not None
        friend_data_size = len(friend_recommender.user_profiles) if friend_recommender.user_profiles is not None else 0
        
        # Overall health status
        all_models_healthy = workout_model_loaded and friend_model_loaded
        
        model_info = {
            'workout_recommender': {
                'loaded': workout_model_loaded,
                'data_size': workout_data_size,
                'last_reload': workout_recommender.last_reload
            },
            'friend_recommender': {
                'loaded': friend_model_loaded,
                'data_size': friend_data_size,
                'last_reload': friend_recommender.last_reload
            },
            'all_models_healthy': all_models_healthy
        }
        
        if not all_models_healthy:
            return Response({
                'success': False,
                'message': 'Some AI models are not loaded',
                'model_info': model_info
            }, status=status.HTTP_503_SERVICE_UNAVAILABLE)
        
        return Response({
            'success': True,
            'message': 'All AI models are healthy',
            'model_info': model_info
        }, status=status.HTTP_200_OK)
        
    except Exception as e:
        logger.error(f"Error in health_check: {str(e)}")
        return Response({
            'success': False,
            'message': f'Health check failed: {str(e)}',
            'model_status': 'error'
        }, status=status.HTTP_500_INTERNAL_SERVER_ERROR)