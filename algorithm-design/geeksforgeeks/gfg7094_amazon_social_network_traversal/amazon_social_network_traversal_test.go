package gfg7094

import "testing"

var network = Network{
	map[string][]string{
		"Jack":  {"Jane", "John"},
		"John":  {"Alice", "Jack", "Jane"},
		"Alice": {"Bob"},
		"Bob":   {"Alice", "Jane"},
		"Jane":  {"Jack", "John"},
		"Loner": {},
	},
	map[string][]string{
		"Jack":  {"Science 1"},
		"John":  {"Science 1", "Arts"},
		"Alice": {"Science 1", "Science 2", "Arts"},
		"Bob":   {"Arts", "Sports"},
		"Jane":  {"Science 1", "Science 2", "Arts", "Sports"},
		"Loner": {"Philosophy"},
	},
}

var other = Network{
	map[string][]string{
		"Student1": {"Student2", "Student3"},
		"Student2": {"Student1", "Student3"},
		"Student3": {"Student1", "Student2"},
	},
	map[string][]string{
		"Student1": {"Course1"},
		"Student2": {"Course2"},
		"Student3": {"Course3"},
	},
}

func generic(t *testing.T, result []string, expected []string) {
	if result == nil {
		t.Errorf("GetRankedCourses returns nil slice!")
		return
	}
	if len(expected) != len(result) {
		t.Errorf("GetRankedCourses returns slice with incorrect length!")
		return
	}
	for i := range expected {
		if expected[i] != result[i] {
			t.Errorf("GetRankedCourses returns wrong values in slice!")
		}
	}
}

func TestLoner(t *testing.T) {
	expected := []string{}
	result := (&network).GetRankedCourses("Loner")
	generic(t, result, expected)
}

func TestJack(t *testing.T) {
	expected := []string{"Arts", "Science 2", "Sports"}
	result := (&network).GetRankedCourses("Jack")
	generic(t, result, expected)
}

func TestJane(t *testing.T) {
	expected := []string{}
	result := (&network).GetRankedCourses("Jane")
	generic(t, result, expected)
}

func TestLeftovers(t *testing.T) {
	result1 := (&network).GetAttendedCoursesForUser("")
	if len(result1) != 0 {
		t.Errorf("GetAttendedCoursesForUser returns incorrect value for unknown student!")
		return
	}
	result2 := (&network).GetDirectFriendsForUser("")
	if len(result2) != 0 {
		t.Errorf("GetDirectFriendsForUser returns incorrect value for unknown student!")
		return
	}
	result3 := (&other).GetRankedCourses("Student1")
	if len(result3) != 2 {
		t.Errorf("GetRankedCourses returns incorrect result for an even network!")
		return
	}
}
