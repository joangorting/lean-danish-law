import DkLaw.Basic
import DkLaw.D.A19530016930
import DkLaw.D.A20170051029

namespace DkLaw.C.A20130034929
open DkLaw

def extRefs_A19530016930_0 : List ExtParaRef := [⟨"§ 15", "A19530016930", "71", 7⟩]
def expectedExtFaults_A19530016930_0 : List ParaFault := []
theorem ext_verified_A19530016930_0 : checkExtParaRefsTo DkLaw.D.A19530016930.law extRefs_A19530016930_0 = expectedExtFaults_A19530016930_0 := by decide +kernel

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20170051029", "1", 2⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

end DkLaw.C.A20130034929
