import DkLaw.Basic
import DkLaw.D.A20200135429

namespace DkLaw.C.B20200097805
open DkLaw

def extRefs_A20200135429_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20200135429", "20", 0⟩, ⟨"§ 6", "A20200135429", "20", 1⟩, ⟨"§ 10, stk. 1", "A20200135429", "20", 2⟩, ⟨"§ 17, stk. 1", "A20200135429", "20", 2⟩]
def expectedExtFaults_A20200135429_0 : List ParaFault := []
theorem ext_verified_A20200135429_0 : checkExtParaRefsTo DkLaw.D.A20200135429.law extRefs_A20200135429_0 = expectedExtFaults_A20200135429_0 := by decide +kernel

end DkLaw.C.B20200097805
