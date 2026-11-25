import '../models/event_model.dart';

const initialEvents = <Event>[
  Event(id: '1', cat: EventCategory.birthday, title: 'Birthday', desc: 'This is a Birthday Party', date: '21 Jan', time: '6:00 PM', location: 'Cairo, Egypt', fav: true),
  Event(id: '2', cat: EventCategory.meeting, title: 'Meeting', desc: 'Meeting for updating the development method', date: '22 Jan', time: '10:00 AM', location: 'Smart Village, Giza'),
  Event(id: '3', cat: EventCategory.exhibition, title: 'Exhibition', desc: 'Discover unique exhibitions and talents', date: '23 Jan', time: '5:30 PM', location: 'Grand Egyptian Museum'),
  Event(id: '4', cat: EventCategory.sport, title: 'Sport', desc: 'We’re going to play football', date: '24 Jan', time: '4:00 PM', location: 'Al Ahly Club, Nasr City'),
  Event(id: '5', cat: EventCategory.book, title: 'Book Club', desc: 'Reading and discussing a new novel', date: '25 Jan', time: '7:00 PM', location: 'Zamalek, Cairo'),
];

class OnboardingPage {
  final String title;
  final String body;
  final EventCategory cat;
  const OnboardingPage(this.title, this.body, this.cat);
}

const onboardingPages = <OnboardingPage>[
  OnboardingPage('Personalize Your Experience', 'Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.', EventCategory.birthday),
  OnboardingPage('Find Events That Inspire You', 'Dive into a world of events crafted to fit your unique interests. Whether you’re into live music, art workshops, or professional networking, we have something for everyone.', EventCategory.exhibition),
  OnboardingPage('Effortless Event Planning', 'Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites to scheduling reminders, we’ve got you covered.', EventCategory.meeting),
  OnboardingPage('Connect with Friends & Share Moments', 'Make every event memorable by sharing the experience with others. Capture and celebrate the moments with your network.', EventCategory.book),
];
