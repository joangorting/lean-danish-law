import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20190077929

namespace DkLaw.C.A20240069129
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 10, stk. 3", "A20120010129", "3", 0⟩, ⟨"§ 10, stk. 3", "A20120010129", "9", 0⟩, ⟨"§ 10, stk. 4", "A20120010129", "9", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20190077929_0 : List ExtParaRef := [⟨"§ 21 a, stk. 6", "A20190077929", "67", 6⟩, ⟨"§ 21 a, stk. 6", "A20190077929", "67", 7⟩, ⟨"§ 21 a, stk. 6", "A20190077929", "67", 8⟩, ⟨"§ 21 a, stk. 6", "A20190077929", "67", 9⟩, ⟨"§ 21 a, stk. 6", "A20190077929", "67", 10⟩, ⟨"§ 21 a, stk. 6", "A20190077929", "67", 11⟩]
def expectedExtFaults_A20190077929_0 : List ParaFault := []
theorem ext_verified_A20190077929_0 : checkExtParaRefsTo DkLaw.D.A20190077929.law extRefs_A20190077929_0 = expectedExtFaults_A20190077929_0 := by decide +kernel

end DkLaw.C.A20240069129
