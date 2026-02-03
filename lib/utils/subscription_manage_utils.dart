class SubscriptionManageUtils {

 // Define max limits based on plan
static int getMaxImages(String? planName) {
  switch (planName) {
    case 'Basic':
      return 3;
    case 'Plus':
      return 5;
    case 'Gold':
      return 8;
    case 'Platinum':
      return 10;
    default:
      return 3; // fallback if plan is unknown
  }
}


 // Function to get max hobbies based on plan
static int? getMaxHobbies(String? planName) {
  switch (planName) {
    case 'Basic':
      return 3;
    case 'Plus':
      return 5;
    case 'Gold':
      return 10;
    case 'Platinum':
      return null; // Unlimited
    default:
      return 3; // default fallback
  }
}

}