import DkLaw.Basic
import DkLaw.D.A20190076629
import DkLaw.D.A20230109229
import DkLaw.D.A20250129829

namespace DkLaw.C.B20230091705
open DkLaw

def extRefs_A20190076629_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20190076629", "41", 3⟩, ⟨"§ 10, stk. 3", "A20190076629", "47", 1⟩, ⟨"§ 10, stk. 3", "A20190076629", "47", 2⟩, ⟨"§ 10, stk. 3", "A20190076629", "47", 3⟩, ⟨"§ 10, stk. 3", "A20190076629", "47", 5⟩, ⟨"§ 10, stk. 3", "A20190076629", "47", 6⟩]
def expectedExtFaults_A20190076629_0 : List ParaFault := []
theorem ext_verified_A20190076629_0 : checkExtParaRefsTo DkLaw.D.A20190076629.law extRefs_A20190076629_0 = expectedExtFaults_A20190076629_0 := by decide +kernel

def extRefs_A20230109229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230109229", "2", 1⟩, ⟨"§ 3, stk. 3", "A20230109229", "2", 1⟩]
def expectedExtFaults_A20230109229_0 : List ParaFault := []
theorem ext_verified_A20230109229_0 : checkExtParaRefsTo DkLaw.D.A20230109229.law extRefs_A20230109229_0 = expectedExtFaults_A20230109229_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 3, stk. 6", "A20250129829", "526", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20230091705
