import DkLaw.Basic
import DkLaw.D.A20010024730
import DkLaw.D.A20250129429
import DkLaw.D.A20260044129
import DkLaw.D.A20260047029
import DkLaw.D.A20260070029
import DkLaw.D.A20260087029

namespace DkLaw.C.B20250067805
open DkLaw

def extRefs_A20010024730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20010024730", "1", 0⟩]
def expectedExtFaults_A20010024730_0 : List ParaFault := []
theorem ext_verified_A20010024730_0 : checkExtParaRefsTo DkLaw.D.A20010024730.law extRefs_A20010024730_0 = expectedExtFaults_A20010024730_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 7, stk. 4", "A20250129429", "152", 0⟩, ⟨"§ 7, stk. 4", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260044129_0 : List ExtParaRef := [⟨"§ 10", "A20260044129", "3", 1⟩, ⟨"§ 11", "A20260044129", "3 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260044129", "3 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260044129", "29 a", 0⟩]
def expectedExtFaults_A20260044129_0 : List ParaFault := []
theorem ext_verified_A20260044129_0 : checkExtParaRefsTo DkLaw.D.A20260044129.law extRefs_A20260044129_0 = expectedExtFaults_A20260044129_0 := by decide +kernel

def extRefs_A20260047029_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20260047029", "1", 4⟩, ⟨"§ 12, stk. 4", "A20260047029", "1", 4⟩, ⟨"§ 14, stk. 1", "A20260047029", "5 a", 1⟩, ⟨"§ 14, stk. 2", "A20260047029", "5 a", 2⟩, ⟨"§ 14, stk. 2", "A20260047029", "5 a", 3⟩, ⟨"§ 14, stk. 3", "A20260047029", "5 a", 6⟩, ⟨"§ 70", "A20260047029", "5 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260047029", "5 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260047029", "49 a", 0⟩]
def expectedExtFaults_A20260047029_0 : List ParaFault := []
theorem ext_verified_A20260047029_0 : checkExtParaRefsTo DkLaw.D.A20260047029.law extRefs_A20260047029_0 = expectedExtFaults_A20260047029_0 := by decide +kernel

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20260070029", "8 a", 1⟩, ⟨"§ 14, stk. 2", "A20260070029", "8 a", 2⟩, ⟨"§ 14, stk. 2", "A20260070029", "8 a", 3⟩, ⟨"§ 14, stk. 2", "A20260070029", "8 a", 5⟩, ⟨"§ 69", "A20260070029", "8 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260070029", "8 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260070029", "40 b", 0⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260087029", "14", 2⟩, ⟨"§ 4, stk. 1", "A20260087029", "14", 3⟩, ⟨"§ 4, stk. 1", "A20260087029", "14", 7⟩, ⟨"§ 4, stk. 1", "A20260087029", "19 f", 0⟩, ⟨"§ 4, stk. 2", "A20260087029", "14", 2⟩, ⟨"§ 6, stk. 1", "A20260087029", "14", 3⟩, ⟨"§ 7, stk. 1", "A20260087029", "14", 2⟩, ⟨"§ 8", "A20260087029", "14", 7⟩, ⟨"§ 9, stk. 1", "A20260087029", "19 f", 0⟩, ⟨"§ 15, stk. 1", "A20260087029", "14", 10⟩, ⟨"§ 15, stk. 1", "A20260087029", "14", 2⟩, ⟨"§ 16", "A20260087029", "19 f", 5⟩, ⟨"§ 18, stk. 1", "A20260087029", "9", 4⟩, ⟨"§ 18, stk. 1", "A20260087029", "33", 4⟩, ⟨"§ 18, stk. 1", "A20260087029", "33", 5⟩, ⟨"§ 18, stk. 1", "A20260087029", "33", 6⟩, ⟨"§ 18, stk. 1", "A20260087029", "33", 7⟩, ⟨"§ 18, stk. 2", "A20260087029", "33", 4⟩, ⟨"§ 18, stk. 3", "A20260087029", "9", 4⟩, ⟨"§ 18, stk. 3", "A20260087029", "33", 4⟩, ⟨"§ 18, stk. 3", "A20260087029", "33", 5⟩, ⟨"§ 18, stk. 3", "A20260087029", "33", 6⟩, ⟨"§ 18, stk. 3", "A20260087029", "33", 7⟩, ⟨"§ 30, stk. 2", "A20260087029", "5", 0⟩, ⟨"§ 30, stk. 2", "A20260087029", "9", 0⟩, ⟨"§ 63", "A20260087029", "14", 10⟩, ⟨"§ 63", "A20260087029", "19 f", 5⟩, ⟨"§ 63", "A20260087029", "15", 0⟩, ⟨"§ 63", "A20260087029", "17", 0⟩, ⟨"§ 64, stk. 2", "A20260087029", "14", 5⟩, ⟨"§ 74, stk. 2", "A20260087029", "55", 1⟩, ⟨"Indledning (hjemmel)", "A20260087029", "14", 8⟩, ⟨"Indledning (hjemmel)", "A20260087029", "14", 9⟩, ⟨"Indledning (hjemmel)", "A20260087029", "14", 10⟩, ⟨"Indledning (hjemmel)", "A20260087029", "19 f", 4⟩, ⟨"Indledning (hjemmel)", "A20260087029", "51 d", 0⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := [⟨"§ 63", "A20260087029 § 15", "repealed_para"⟩]
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20250067805
