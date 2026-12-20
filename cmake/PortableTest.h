#pragma once

// Small portable test harness replacing the Visual Studio CppUnitTest dependency.
// It keeps the TEST_CLASS/TEST_METHOD/Assert syntax used by the existing tests.

#include <cmath>
#include <cstdio>
#include <exception>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <string>

#define TEST_CLASS(name) struct name
#define TEST_METHOD(name) void name()

namespace PortableTest
{
	inline void fail(const std::string& message)
	{
		throw std::runtime_error(message);
	}
}

struct Assert
{
	static void IsTrue(bool condition, const char* message = nullptr)
	{
		if (!condition)
			PortableTest::fail(message ? message : "Assert::IsTrue failed");
	}

	static void IsFalse(bool condition, const char* message = nullptr)
	{
		if (condition)
			PortableTest::fail(message ? message : "Assert::IsFalse failed");
	}

	template <typename T, typename U>
	static void AreEqual(const T& expected, const U& actual, const char* message = nullptr)
	{
		if (!(expected == actual))
		{
			std::ostringstream out;
			out << (message ? message : "Assert::AreEqual failed") << " (expected " << expected << ", actual " << actual << ")";
			PortableTest::fail(out.str());
		}
	}

	template <typename T, typename U, typename Tolerance>
	static void AreEqual(const T& expected, const U& actual, Tolerance tolerance, const char* message = nullptr)
	{
		const double diff = std::fabs(static_cast<double>(expected) - static_cast<double>(actual));
		if (!(diff <= static_cast<double>(tolerance)))
		{
			std::ostringstream out;
			out << (message ? message : "Assert::AreEqual failed") << " (expected " << expected << ", actual " << actual << ", tolerance " << tolerance << ", diff " << diff << ")";
			PortableTest::fail(out.str());
		}
	}
};

namespace PortableTest
{
	class TestRunner
	{
	public:
		template <typename Fn>
		void run(const char* suite, const char* name, Fn&& fn)
		{
			++m_total;
			try
			{
				fn();
				std::cout << "[PASS] " << suite << "." << name << "\n";
			}
			catch (const std::exception& ex)
			{
				++m_failed;
				std::cout << "[FAIL] " << suite << "." << name << ": " << ex.what() << "\n";
			}
			catch (...)
			{
				++m_failed;
				std::cout << "[FAIL] " << suite << "." << name << ": unknown exception\n";
			}
		}

		int finish() const
		{
			std::cout << m_total - m_failed << "/" << m_total << " tests passed\n";
			return m_failed == 0 ? 0 : 1;
		}

	private:
		int m_total = 0;
		int m_failed = 0;
	};
}
