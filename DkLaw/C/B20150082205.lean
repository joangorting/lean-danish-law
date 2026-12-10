import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260043229

namespace DkLaw.C.B20150082205
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20250033129", "67", 0⟩, ⟨"§ 11, stk. 1", "A20250033129", "67", 0⟩, ⟨"§ 11, stk. 3", "A20250033129", "84", 0⟩, ⟨"§ 11, stk. 3", "A20250033129", "87", 0⟩, ⟨"§ 11, stk. 3", "A20250033129", "90", 3⟩, ⟨"§ 11, stk. 3", "A20250033129", "94", 2⟩, ⟨"§ 11, stk. 3", "A20250033129", "95", 4⟩, ⟨"§ 11, stk. 3", "A20250033129", "97", 0⟩, ⟨"§ 11, stk. 3", "A20250033129", "99", 0⟩, ⟨"§ 11, stk. 3", "A20250033129", "101", 5⟩, ⟨"§ 11, stk. 3", "A20250033129", "101", 6⟩, ⟨"§ 11, stk. 3", "A20250033129", "101", 7⟩, ⟨"§ 18, stk. 3", "A20250033129", "159", 0⟩, ⟨"§ 18, stk. 3", "A20250033129", "188", 0⟩, ⟨"§ 24, stk. 5", "A20250033129", "31", 0⟩, ⟨"§ 24, stk. 5", "A20250033129", "153", 2⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 21", "A20260043229", "13", 2⟩, ⟨"§ 21", "A20260043229", "13", 3⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20150082205
