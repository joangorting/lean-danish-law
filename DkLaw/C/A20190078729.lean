import DkLaw.Basic
import DkLaw.D.A20190077929
import DkLaw.D.A20250105429

namespace DkLaw.C.A20190078729
open DkLaw

def extRefs_A20190077929_0 : List ExtParaRef := [⟨"§ 15 c, stk. 6", "A20190077929", "67", 6⟩, ⟨"§ 15 c, stk. 6", "A20190077929", "67", 7⟩, ⟨"§ 15 c, stk. 6", "A20190077929", "67", 8⟩, ⟨"§ 15 c, stk. 6", "A20190077929", "67", 9⟩, ⟨"§ 15 c, stk. 6", "A20190077929", "67", 10⟩, ⟨"§ 15 c, stk. 6", "A20190077929", "67", 11⟩]
def expectedExtFaults_A20190077929_0 : List ParaFault := []
theorem ext_verified_A20190077929_0 : checkExtParaRefsTo DkLaw.D.A20190077929.law extRefs_A20190077929_0 = expectedExtFaults_A20190077929_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 9 b, stk. 4", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

end DkLaw.C.A20190078729
