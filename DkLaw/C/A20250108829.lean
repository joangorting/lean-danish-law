import DkLaw.Basic
import DkLaw.D.A19220014930
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029
import DkLaw.D.A20250150029

namespace DkLaw.C.A20250108829
open DkLaw

def extRefs_A19220014930_0 : List ExtParaRef := [⟨"§ 8", "A19220014930", "14", 0⟩]
def expectedExtFaults_A19220014930_0 : List ParaFault := []
theorem ext_verified_A19220014930_0 : checkExtParaRefsTo DkLaw.D.A19220014930.law extRefs_A19220014930_0 = expectedExtFaults_A19220014930_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240001229", "5", 0⟩, ⟨"§ 7, stk. 1", "A20240001229", "11", 0⟩, ⟨"§ 7, stk. 1", "A20240001229", "13", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 4", "A20240046029", "1", 0⟩, ⟨"§ 4", "A20240046029", "2", 1⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 3", "A20250150029", "33", 0⟩, ⟨"§ 3", "A20250150029", "1", 4⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := [⟨"§ 3", "A20250150029 § 1, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.A20250108829
