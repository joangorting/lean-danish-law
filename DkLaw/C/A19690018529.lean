import DkLaw.Basic
import DkLaw.D.A19220014930
import DkLaw.D.A20240046029
import DkLaw.D.A20250150029

namespace DkLaw.C.A19690018529
open DkLaw

def extRefs_A19220014930_0 : List ExtParaRef := [⟨"§ 22, stk. 1", "A19220014930", "39", 0⟩, ⟨"§ 22, stk. 1", "A19220014930", "42", 5⟩, ⟨"§ 22, stk. 1", "A19220014930", "42", 6⟩]
def expectedExtFaults_A19220014930_0 : List ParaFault := [⟨"§ 22, stk. 1", "A19220014930 § 42, stk. 5", "stk_out_of_range"⟩, ⟨"§ 22, stk. 1", "A19220014930 § 42, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A19220014930_0 : checkExtParaRefsTo DkLaw.D.A19220014930.law extRefs_A19220014930_0 = expectedExtFaults_A19220014930_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 3, stk. 2", "A20240046029", "1", 0⟩, ⟨"§ 3, stk. 4", "A20240046029", "3", 1⟩, ⟨"§ 4, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 4, stk. 1", "A20240046029", "2", 1⟩, ⟨"§ 4, stk. 2", "A20240046029", "20 b", 0⟩, ⟨"§ 4, stk. 2", "A20240046029", "32", 0⟩, ⟨"§ 4, stk. 4", "A20240046029", "28", 0⟩, ⟨"§ 7", "A20240046029", "73", 0⟩, ⟨"§ 9", "A20240046029", "85", 0⟩, ⟨"§ 13, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 13, stk. 1", "A20240046029", "2", 1⟩, ⟨"§ 13, stk. 2", "A20240046029", "16", 1⟩, ⟨"§ 15", "A20240046029", "4", 2⟩, ⟨"§ 22, stk. 1", "A20240046029", "1", 0⟩, ⟨"§ 22, stk. 1", "A20240046029", "2", 0⟩, ⟨"§ 22, stk. 1", "A20240046029", "3", 0⟩, ⟨"§ 22, stk. 1", "A20240046029", "4", 2⟩, ⟨"§ 22, stk. 1", "A20240046029", "6", 2⟩, ⟨"§ 22, stk. 1", "A20240046029", "7", 0⟩, ⟨"§ 22, stk. 1", "A20240046029", "11", 0⟩, ⟨"§ 22, stk. 1", "A20240046029", "13", 2⟩, ⟨"§ 22, stk. 1", "A20240046029", "15", 0⟩, ⟨"§ 22, stk. 1", "A20240046029", "16", 0⟩, ⟨"§ 22, stk. 1", "A20240046029", "23", 8⟩, ⟨"§ 22, stk. 1", "A20240046029", "35", 0⟩, ⟨"§ 22, stk. 1", "A20240046029", "36", 0⟩, ⟨"§ 22, stk. 1", "A20240046029", "38", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := [⟨"§ 4, stk. 2", "A20240046029 § 20 b", "missing_para"⟩, ⟨"§ 4, stk. 2", "A20240046029 § 32", "repealed_para"⟩, ⟨"§ 4, stk. 4", "A20240046029 § 28", "repealed_para"⟩, ⟨"§ 7", "A20240046029 § 73", "repealed_para"⟩, ⟨"§ 13, stk. 2", "A20240046029 § 16", "repealed_para"⟩, ⟨"§ 22, stk. 1", "A20240046029 § 6, stk. 2", "stk_out_of_range"⟩, ⟨"§ 22, stk. 1", "A20240046029 § 13", "repealed_para"⟩, ⟨"§ 22, stk. 1", "A20240046029 § 15", "repealed_para"⟩, ⟨"§ 22, stk. 1", "A20240046029 § 16", "repealed_para"⟩, ⟨"§ 22, stk. 1", "A20240046029 § 23, stk. 8", "stk_out_of_range"⟩, ⟨"§ 22, stk. 1", "A20240046029 § 35", "missing_para"⟩, ⟨"§ 22, stk. 1", "A20240046029 § 36", "missing_para"⟩, ⟨"§ 22, stk. 1", "A20240046029 § 38", "missing_para"⟩]
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20250150029", "2", 3⟩, ⟨"§ 5, stk. 2", "A20250150029", "2", 4⟩, ⟨"§ 5, stk. 2", "A20250150029", "2", 6⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.A19690018529
