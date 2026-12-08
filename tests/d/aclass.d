// And "getter" and "setter" methods like so:
class MyClass(T, U) {
    T _data;
    U _other;
    
    // Constructors are always named 'this'.
    this(T t, U u) {
        // This will call the setter methods below.
        data = t;
        other = u;
    }
    
    // getters
    @property T data() {
        return _data;
    }
    
    @property U other() {
        return _other;
    }
    
    // setters
    @property void data(T t) {
        _data = t;
    }
    
    @property void other(U u) {
        _other = u;
    }
}

// And we use them in this manner:
void main() {
    auto mc = new MyClass!(int, string)(7, "seven");
    
    // Import the 'stdio' module from the standard library for writing to
    // console (imports can be local to a scope).
    import std.stdio;
    
    // Call the getters to fetch the values.
    writefln("Earlier: data = %d, str = %s", mc.data, mc.other);
    
    // Call the setters to assign new values.
    mc.data = 8;
    mc.other = "eight";
   
    // Call the getters again to fetch the new values.
    writefln("Later: data = %d, str = %s", mc.data, mc.other);
}
