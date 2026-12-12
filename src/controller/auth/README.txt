export const RegisterUserController = async (req: Request, res: Response) => {
  try {
    const { name, email, password, phone } = req.body;

    if (!name || !email || !password) {
      return res.status(400).send({ message: "Name, email and password are required", status: false });
    }
    if (String(password).length < 8) {
      return res.status(400).send({ message: "Password must be at least 8 characters", status: false });
    }
 
    const existing = await getUser(email);
    if (existing) {
      return res.status(409).send({ message: "An account with this email already exists", status: false });
    }

    // Only these fields are passed on, so the role always defaults to "user".
    const user = await CreateUserService({ name, email, password, phone });
    return res.status(201).send({ message: "Account created", status: true, data: user });
  } catch (error) {
    console.error(error);
    return res.status(500).send({ message: "Something went wrong", status: false });
  }
};


try {
  const res = await CreateAccount(data);
  if (res.status) {
    toast.success(res.message);
    router.push("/auth");
  } else {
    toast.error(res.message);
  }
} catch (error: any) {
  toast.error(error?.response?.data?.message ?? "Could not create the account");
} finally {
  setIsLoading(false);
}

const submitForm = async (e: React.FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    setIsLoading(true);

    try {
      // TODO: Replace with your API request
      const data = {
        name,
        password,
        email,
      };
       const res = await CreateAccount(data);
       if(res.status){
        toast.success(res.message);
        router.push("/auth");
       }else{
        toast.error(res.message)
       }
} catch (error: any) {
  toast.error(error?.response?.data?.message ?? "Could not create the account");
} finally {
  setIsLoading(false);
}
      
    } finally {
      setIsLoading(false);
    }
  