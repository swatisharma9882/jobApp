import 'package:get/get.dart';
import 'package:nas_iii/data/model/response_model/contact_us_response.dart';

class ContactUsController extends GetxController {
  // -----------------------
  // General Information
  // -----------------------

  final String title = "NAS Privacy Notice: Lifestyle Clients and Lifestyle Assistant";

  final String contactTitle = "Contact Us";

  final String contactEmail = "support@letsnas.com";
  final String companyName = "nas Tech Ltd.";
  final String companyAddress = "Dubai International Financial Centre (DIFC), UAE";

  // -----------------------
  // Privacy Notice Sections
  // -----------------------

  final sections = <ContactUsResponse>[
    ContactUsResponse(
      title: '1. Scope',
      content: '''
This Privacy Notice applies to:
- Users who request help with tasks (“Lifestyle Clients”)
- Users who offer help through the app (“Lifestyle Assistants”)
- Visitors to our website and app platforms

This policy does not apply to third-party services or platforms that NAS may link to or integrate with.
      ''',
    ),
    ContactUsResponse(
      title: '2. Information We Collect',
      content: '''
We collect the following types of information:

a. Information You Provide
- Name, phone number, and email address
- Profile details (photo, preferences, availability)
- Location or address (for task matching)
- Payment information (processed via third-party gateways)
- Feedback, ratings, and support messages

b. Information Created During Use
- Task history (tasks requested, completed, or canceled)
- Communication between clients and assistants
- Usage patterns and preferences
- Search activity and in-app interactions

c. Device & Technical Data
- Device type, OS version, browser information
- IP address and geolocation
- Crash logs and diagnostic data
      ''',
    ),
    ContactUsResponse(
      title: '3. How We Use Your Information',
      content: '''
nas uses your information to:
- Provide, personalize, and improve our Services
- Match clients and assistants efficiently
- Facilitate payments and subscriptions
- Communicate with users (support, confirmations, marketing with consent)
- Monitor safety, security, and fraud
- Conduct analytics and performance tracking
      ''',
    ),
    ContactUsResponse(
      title: '4. Sharing of Information',
      content: '''
We do not sell your personal information. We may share information in the following cases:

a. With Other Users  
When a task is posted or accepted, relevant information is shared between the client and the assistant.

b. With Service Providers  
Payment processors, cloud storage providers, analytics services, customer support partners, and hosting providers.

c. For Legal and Regulatory Purposes  
To comply with legal obligations or law enforcement requests.  
To enforce our Terms of Service or protect NAS’s rights.

d. With Consent  
In specific cases where you give consent for your data to be shared.
      ''',
    ),
    ContactUsResponse(
      title: '5. Cookies and Tracking Technologies',
      content: '''
We may use cookies and similar technologies to:
- Remember user preferences
- Track usage for analytics
- Deliver targeted content (only with consent)

Users may adjust cookie preferences through their browser or in-app settings.
      ''',
    ),
    ContactUsResponse(
      title: '6. Your Choices and Rights',
      content: '''
Depending on your jurisdiction, you may have the right to:
- Access, update, or correct your personal information
- Request deletion of your data
- Opt out of non-essential marketing communications
- Restrict or object to certain data processing

To exercise your rights, contact us at: support@letsnas.com
      ''',
    ),
    ContactUsResponse(
      title: '7. Data Retention and Deletion',
      content: '''
nas allows users to request the deletion of their personal data in accordance with applicable data protection laws.

a. How to Request Deletion  
Users can request deletion of their account and personal data through:
- In-app settings under Account > Delete My Account  
- Email: support@letsnas.com (subject: “Data Deletion Request”)

We may verify your identity before processing the request.

b. What Happens After You Request Deletion  
Once verified:
- Your user profile will be permanently deleted.
- All task history, messages, and ratings will be anonymized or erased.
- Payment details stored with third-party processors will be unlinked or deleted per their policy.
- Your data will be removed from active databases within 30 days.
- Backups may retain encrypted data for up to 90 days.

c. Exceptions  
We may retain data longer if:
- Required by law (tax/regulatory)
- Needed for dispute resolution or fraud prevention
- Aggregated or anonymized (non-identifiable) data.
      ''',
    ),
    ContactUsResponse(
      title: '8. Security Measures',
      content: '''
We implement safeguards such as:
- Encryption
- Secure access protocols
- Limited access to personal data by staff and service providers.

However, no system is completely secure. Users are encouraged to keep their login credentials confidential.
      ''',
    ),
    ContactUsResponse(
      title: '9. Children’s Privacy',
      content: '''
nas is not directed to children under 18. We do not knowingly collect personal data from minors.
If you believe a child has used our platform, contact us immediately.
      ''',
    ),
    ContactUsResponse(
      title: '10. International Users',
      content: '''
Your data may be transferred to and processed in countries where we or our service providers operate.
We ensure data is handled with adequate protection regardless of location.
      ''',
    ),
    ContactUsResponse(
      title: '11. Updates to This Privacy Notice',
      content: '''
We may update this Privacy Notice to reflect changes in our practices or legal requirements.
Material changes will be notified via the app or email.
      ''',
    ),
    ContactUsResponse(
      title: '12. Contact Us',
      content: '''
If you have any questions about this Privacy Notice or our data practices, contact us at:

support@letsnas.com  
nas Tech Ltd.  
Dubai International Financial Centre (DIFC), UAE
      ''',
    ),
  ].obs;
}
