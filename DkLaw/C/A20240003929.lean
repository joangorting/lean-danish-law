import DkLaw.Basic
import DkLaw.D.A20250150029
import DkLaw.D.A20260043229
import DkLaw.D.A20260046429
import DkLaw.D.A20260046829

namespace DkLaw.C.A20240003929
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 24, stk. 3", "A20250150029", "7 b", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260043229", "224 a", 0⟩, ⟨"§ 3, stk. 1", "A20260043229", "10", 2⟩, ⟨"§ 6, stk. 1", "A20260043229", "245 c", 2⟩, ⟨"§ 15, stk. 2", "A20260043229", "204", 0⟩, ⟨"§ 16, stk. 1", "A20260043229", "245 c", 2⟩, ⟨"§ 16, stk. 2", "A20260043229", "245 c", 2⟩, ⟨"§ 16, stk. 6", "A20260043229", "245 c", 2⟩, ⟨"§ 17", "A20260043229", "245 c", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20260046429", "4", 0⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260046829", "11", 0⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.A20240003929
