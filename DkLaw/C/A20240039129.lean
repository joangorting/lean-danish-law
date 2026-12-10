import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20190077929
import DkLaw.D.A20250105429

namespace DkLaw.C.A20240039129
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 28, stk. 3", "A20120010129", "9", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20190077929_0 : List ExtParaRef := [⟨"§ 45 a, stk. 6", "A20190077929", "67", 6⟩, ⟨"§ 45 a, stk. 6", "A20190077929", "67", 7⟩, ⟨"§ 45 a, stk. 6", "A20190077929", "67", 8⟩, ⟨"§ 45 a, stk. 6", "A20190077929", "67", 9⟩, ⟨"§ 45 a, stk. 6", "A20190077929", "67", 10⟩, ⟨"§ 45 a, stk. 6", "A20190077929", "67", 11⟩]
def expectedExtFaults_A20190077929_0 : List ParaFault := []
theorem ext_verified_A20190077929_0 : checkExtParaRefsTo DkLaw.D.A20190077929.law extRefs_A20190077929_0 = expectedExtFaults_A20190077929_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 4 b, stk. 5", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

end DkLaw.C.A20240039129
