import DkLaw.Basic
import DkLaw.D.A20020079029

namespace DkLaw.C.B20010019305
open DkLaw

def extRefs_A20020079029_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20020079029", "12", 2⟩]
def expectedExtFaults_A20020079029_0 : List ParaFault := []
theorem ext_verified_A20020079029_0 : checkExtParaRefsTo DkLaw.D.A20020079029.law extRefs_A20020079029_0 = expectedExtFaults_A20020079029_0 := by decide +kernel

end DkLaw.C.B20010019305
