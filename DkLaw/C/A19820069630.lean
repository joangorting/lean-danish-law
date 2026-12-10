import DkLaw.Basic
import DkLaw.D.A19220014930
import DkLaw.D.A20240124329
import DkLaw.D.A20250150029

namespace DkLaw.C.A19820069630
open DkLaw

def extRefs_A19220014930_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A19220014930", "14", 0⟩]
def expectedExtFaults_A19220014930_0 : List ParaFault := []
theorem ext_verified_A19220014930_0 : checkExtParaRefsTo DkLaw.D.A19220014930.law extRefs_A19220014930_0 = expectedExtFaults_A19220014930_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240124329", "52", 0⟩, ⟨"§ 2, stk. 1", "A20240124329", "12", 0⟩, ⟨"§ 2, stk. 1", "A20240124329", "7", 1⟩, ⟨"§ 2, stk. 2", "A20240124329", "12", 0⟩, ⟨"§ 2, stk. 2", "A20240124329", "51", 0⟩, ⟨"§ 2, stk. 2", "A20240124329", "15", 0⟩, ⟨"§ 3, stk. 4", "A20240124329", "53", 0⟩, ⟨"§ 11, stk. 9", "A20240124329", "6", 0⟩, ⟨"§ 11, stk. 10", "A20240124329", "12", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250150029", "4 b", 0⟩, ⟨"§ 4, stk. 1", "A20250150029", "15 l", 0⟩, ⟨"§ 4, stk. 1", "A20250150029", "18 a", 0⟩, ⟨"§ 4, stk. 4", "A20250150029", "18 a", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := [⟨"§ 4, stk. 1", "A20250150029 § 4 b", "repealed_para"⟩, ⟨"§ 4, stk. 1", "A20250150029 § 15 l", "repealed_para"⟩, ⟨"§ 4, stk. 1", "A20250150029 § 18 a", "repealed_para"⟩, ⟨"§ 4, stk. 4", "A20250150029 § 18 a", "repealed_para"⟩]
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.A19820069630
