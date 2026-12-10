import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20210143630
import DkLaw.D.A20250129429
import DkLaw.D.A20260043229

namespace DkLaw.C.A20260043329
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 38 a, stk. 2", "A20140043329", "9", 0⟩, ⟨"§ 38 a, stk. 2", "A20140043329", "19", 0⟩, ⟨"§ 38 a, stk. 2", "A20140043329", "24", 0⟩, ⟨"§ 38 a, stk. 2", "A20140043329", "28", 0⟩, ⟨"§ 38 a, stk. 2", "A20140043329", "31", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20210143630_0 : List ExtParaRef := [⟨"§ 35, stk. 1", "A20210143630", "2", 0⟩]
def expectedExtFaults_A20210143630_0 : List ParaFault := []
theorem ext_verified_A20210143630_0 : checkExtParaRefsTo DkLaw.D.A20210143630.law extRefs_A20210143630_0 = expectedExtFaults_A20210143630_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 4", "A20250129429", "114 b", 0⟩, ⟨"§ 4", "A20250129429", "114", 0⟩, ⟨"§ 38 a, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 38 a, stk. 1", "A20250129429", "152 e", 0⟩, ⟨"§ 41", "A20250129429", "78", 2⟩, ⟨"§ 48, stk. 4", "A20250129429", "78", 3⟩, ⟨"§ 56, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 56, stk. 1", "A20250129429", "152 e", 0⟩, ⟨"§ 58, stk. 2", "A20250129429", "78", 2⟩, ⟨"§ 58, stk. 3", "A20250129429", "78", 2⟩, ⟨"§ 58, stk. 4", "A20250129429", "78", 3⟩, ⟨"§ 63, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 63, stk. 1", "A20250129429", "152 e", 0⟩, ⟨"§ 69, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 69, stk. 1", "A20250129429", "152 e", 0⟩, ⟨"§ 78, stk. 2", "A20250129429", "290 b", 2⟩, ⟨"§ 81, stk. 5", "A20250129429", "78", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 41", "A20260043229", "5", 3⟩, ⟨"§ 42", "A20260043229", "5", 3⟩, ⟨"§ 44", "A20260043229", "5", 3⟩, ⟨"§ 45, stk. 1", "A20260043229", "5", 3⟩, ⟨"§ 45, stk. 2", "A20260043229", "5", 3⟩, ⟨"§ 45, stk. 5", "A20260043229", "5", 3⟩, ⟨"§ 47, stk. 2", "A20260043229", "345", 0⟩, ⟨"§ 56, stk. 3", "A20260043229", "207", 0⟩, ⟨"§ 56, stk. 3", "A20260043229", "214", 0⟩, ⟨"§ 56, stk. 3", "A20260043229", "214 a", 0⟩, ⟨"§ 56, stk. 3", "A20260043229", "222", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 56, stk. 3", "A20260043229 § 222", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20260043329
