import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20240043529
import DkLaw.D.A20240105029
import DkLaw.D.A20250116429
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20260011829
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 92 e, stk. 2", "A20140043329", "19", 0⟩, ⟨"§ 121, stk. 2", "A20140043329", "19", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 121, stk. 1", "A20240043529", "90", 2⟩, ⟨"§ 121, stk. 1", "A20240043529", "90", 3⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 92, stk. 1", "A20240105029", "25", 0⟩, ⟨"§ 92, stk. 1", "A20240105029", "86", 0⟩, ⟨"§ 92 a, stk. 1", "A20240105029", "25", 0⟩, ⟨"§ 92 a, stk. 1", "A20240105029", "86", 0⟩, ⟨"§ 92 a, stk. 2", "A20240105029", "42", 4⟩, ⟨"§ 92 a, stk. 2", "A20240105029", "42", 5⟩, ⟨"§ 92 a, stk. 2", "A20240105029", "43 b", 2⟩, ⟨"§ 92 a, stk. 2", "A20240105029", "25", 0⟩, ⟨"§ 92 a, stk. 2", "A20240105029", "86", 0⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := [⟨"§ 92 a, stk. 2", "A20240105029 § 42, stk. 5", "stk_out_of_range"⟩, ⟨"§ 92 a, stk. 2", "A20240105029 § 43 b", "missing_para"⟩]
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

def extRefs_A20250116429_0 : List ExtParaRef := [⟨"§ 122 b", "A20250116429", "6", 5⟩]
def expectedExtFaults_A20250116429_0 : List ParaFault := [⟨"§ 122 b", "A20250116429 § 6, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20250116429_0 : checkExtParaRefsTo DkLaw.D.A20250116429.law extRefs_A20250116429_0 = expectedExtFaults_A20250116429_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 56, stk. 5", "A20250129429", "78", 3⟩, ⟨"§ 58", "A20250129429", "78", 2⟩, ⟨"§ 60", "A20250129429", "78", 3⟩, ⟨"§ 60 a, stk. 6", "A20250129429", "78", 3⟩, ⟨"§ 66, stk. 1", "A20250129429", "78", 2⟩, ⟨"§ 66 a, stk. 2", "A20250129429", "78", 3⟩, ⟨"§ 66 a, stk. 5", "A20250129429", "78", 2⟩, ⟨"§ 117, stk. 2", "A20250129429", "293", 1⟩, ⟨"§ 117, stk. 2", "A20250129429", "293 a", 0⟩, ⟨"§ 117 b, stk. 2", "A20250129429", "58", 0⟩, ⟨"§ 118 c, stk. 6", "A20250129429", "26", 2⟩, ⟨"§ 118 c, stk. 6", "A20250129429", "25", 0⟩, ⟨"§ 118 c, stk. 6", "A20250129429", "27", 0⟩, ⟨"§ 118 c, stk. 8", "A20250129429", "50", 3⟩, ⟨"§ 126, stk. 1", "A20250129429", "253", 1⟩, ⟨"§ 126, stk. 1", "A20250129429", "119", 4⟩, ⟨"§ 132, stk. 1", "A20250129429", "78", 3⟩, ⟨"§ 132 a, stk. 7", "A20250129429", "78", 3⟩, ⟨"§ 132 b", "A20250129429", "78", 3⟩, ⟨"§ 134, stk. 1", "A20250129429", "7", 0⟩, ⟨"§ 134, stk. 1", "A20250129429", "10", 0⟩, ⟨"§ 134, stk. 1", "A20250129429", "10 a", 0⟩, ⟨"§ 134, stk. 1", "A20250129429", "10 b", 0⟩, ⟨"§ 134, stk. 5", "A20250129429", "6", 0⟩, ⟨"§ 134, stk. 5", "A20250129429", "9", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 110, stk. 1", "A20250129829", "175", 0⟩, ⟨"§ 112, stk. 2", "A20250129829", "175", 0⟩, ⟨"§ 113, stk. 2", "A20250129829", "996", 0⟩, ⟨"§ 113, stk. 4", "A20250129829", "995", 4⟩, ⟨"§ 119, stk. 3", "A20250129829", "831", 0⟩, ⟨"§ 119, stk. 4", "A20250129829", "731", 0⟩, ⟨"§ 119, stk. 4", "A20250129829", "732", 0⟩, ⟨"§ 119, stk. 7", "A20250129829", "991", 4⟩, ⟨"§ 119 a, stk. 3", "A20250129829", "834", 1⟩, ⟨"§ 119 b", "A20250129829", "733", 1⟩, ⟨"§ 132 d", "A20250129829", "968 a", 2⟩, ⟨"§ 132 d", "A20250129829", "968 a", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20260011829
