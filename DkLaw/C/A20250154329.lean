import DkLaw.Basic
import DkLaw.D.A20200014529
import DkLaw.D.A20210143630
import DkLaw.D.A20240142029
import DkLaw.D.A20250129429
import DkLaw.D.A20260043229

namespace DkLaw.C.A20250154329
open DkLaw

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 33, stk. 4", "A20200014529", "30", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20210143630_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20210143630", "2", 0⟩]
def expectedExtFaults_A20210143630_0 : List ParaFault := []
theorem ext_verified_A20210143630_0 : checkExtParaRefsTo DkLaw.D.A20210143630.law extRefs_A20210143630_0 = expectedExtFaults_A20210143630_0 := by decide +kernel

def extRefs_A20240142029_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20240142029", "24", 0⟩, ⟨"§ 23, stk. 1", "A20240142029", "25", 2⟩, ⟨"§ 23, stk. 1", "A20240142029", "28", 1⟩, ⟨"§ 23, stk. 1", "A20240142029", "32", 1⟩, ⟨"§ 23, stk. 1", "A20240142029", "33", 0⟩, ⟨"§ 23, stk. 1", "A20240142029", "34", 0⟩]
def expectedExtFaults_A20240142029_0 : List ParaFault := []
theorem ext_verified_A20240142029_0 : checkExtParaRefsTo DkLaw.D.A20240142029.law extRefs_A20240142029_0 = expectedExtFaults_A20240142029_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 31, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 31, stk. 1", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 22, stk. 2", "A20260043229", "345", 12⟩, ⟨"§ 33, stk. 1", "A20260043229", "22", 2⟩, ⟨"§ 33, stk. 1", "A20260043229", "345", 12⟩, ⟨"§ 33, stk. 2", "A20260043229", "22", 2⟩, ⟨"§ 33, stk. 2", "A20260043229", "345", 12⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 33, stk. 1", "A20260043229 § 22", "repealed_para"⟩, ⟨"§ 33, stk. 2", "A20260043229 § 22", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20250154329
