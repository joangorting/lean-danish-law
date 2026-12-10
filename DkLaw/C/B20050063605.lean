import DkLaw.Basic
import DkLaw.D.A20200135429

namespace DkLaw.C.B20050063605
open DkLaw

def extRefs_A20200135429_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20200135429", "17", 0⟩]
def expectedExtFaults_A20200135429_0 : List ParaFault := []
theorem ext_verified_A20200135429_0 : checkExtParaRefsTo DkLaw.D.A20200135429.law extRefs_A20200135429_0 = expectedExtFaults_A20200135429_0 := by decide +kernel

end DkLaw.C.B20050063605
