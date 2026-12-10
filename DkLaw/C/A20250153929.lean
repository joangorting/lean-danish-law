import DkLaw.Basic
import DkLaw.D.A20200014529
import DkLaw.D.A20240142029
import DkLaw.D.A20250129429
import DkLaw.D.A20250154129
import DkLaw.D.A20260043229

namespace DkLaw.C.A20250153929
open DkLaw

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 15, stk. 5", "A20200014529", "30", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20240142029_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20240142029", "24", 0⟩, ⟨"§ 12, stk. 2", "A20240142029", "25", 2⟩, ⟨"§ 12, stk. 2", "A20240142029", "28", 1⟩, ⟨"§ 12, stk. 2", "A20240142029", "32", 1⟩, ⟨"§ 12, stk. 2", "A20240142029", "33", 0⟩, ⟨"§ 12, stk. 2", "A20240142029", "34", 0⟩]
def expectedExtFaults_A20240142029_0 : List ParaFault := []
theorem ext_verified_A20240142029_0 : checkExtParaRefsTo DkLaw.D.A20240142029.law extRefs_A20240142029_0 = expectedExtFaults_A20240142029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 13, stk. 1", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 1 a", "A20250154129", "7", 0⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 12, stk. 6", "A20260043229", "345", 0⟩, ⟨"§ 15, stk. 2", "A20260043229", "345", 12⟩, ⟨"§ 15, stk. 2", "A20260043229", "12", 6⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 15, stk. 2", "A20260043229 § 12, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20250153929
