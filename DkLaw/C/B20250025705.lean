import DkLaw.Basic
import DkLaw.D.A20230054229
import DkLaw.D.A20240032729
import DkLaw.D.A20260011829
import DkLaw.D.B20260071805
import DkLaw.D.B20260115005

namespace DkLaw.C.B20250025705
open DkLaw

def extRefs_A20230054229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230054229", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20230054229", "18 b", 0⟩, ⟨"Indledning (hjemmel)", "A20230054229", "20", 0⟩]
def expectedExtFaults_A20230054229_0 : List ParaFault := []
theorem ext_verified_A20230054229_0 : checkExtParaRefsTo DkLaw.D.A20230054229.law extRefs_A20230054229_0 = expectedExtFaults_A20230054229_0 := by decide +kernel

def extRefs_A20240032729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240032729", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20240032729", "16 c", 0⟩]
def expectedExtFaults_A20240032729_0 : List ParaFault := []
theorem ext_verified_A20240032729_0 : checkExtParaRefsTo DkLaw.D.A20240032729.law extRefs_A20240032729_0 = expectedExtFaults_A20240032729_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "61", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 a", 2⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_B20260071805_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "B20260071805", "3", 2⟩, ⟨"§ 3, stk. 2", "B20260071805", "3", 3⟩, ⟨"§ 3, stk. 2", "B20260071805", "4", 1⟩, ⟨"§ 3, stk. 2", "B20260071805", "4", 2⟩, ⟨"§ 3, stk. 2", "B20260071805", "4", 3⟩, ⟨"§ 3, stk. 2", "B20260071805", "4", 4⟩, ⟨"§ 3, stk. 2", "B20260071805", "4", 5⟩, ⟨"§ 3, stk. 2", "B20260071805", "5", 0⟩, ⟨"§ 3, stk. 3", "B20260071805", "3", 2⟩, ⟨"§ 3, stk. 3", "B20260071805", "3", 3⟩, ⟨"§ 3, stk. 3", "B20260071805", "3", 4⟩, ⟨"§ 3, stk. 3", "B20260071805", "3", 5⟩, ⟨"§ 3, stk. 3", "B20260071805", "4", 1⟩, ⟨"§ 3, stk. 3", "B20260071805", "4", 2⟩, ⟨"§ 3, stk. 3", "B20260071805", "4", 3⟩, ⟨"§ 3, stk. 3", "B20260071805", "4", 4⟩, ⟨"§ 3, stk. 3", "B20260071805", "4", 5⟩, ⟨"§ 4, stk. 3", "B20260071805", "83", 0⟩, ⟨"§ 4, stk. 3", "B20260071805", "87", 0⟩, ⟨"§ 15, stk. 1", "B20260071805", "83", 0⟩, ⟨"§ 15, stk. 1", "B20260071805", "87", 0⟩]
def expectedExtFaults_B20260071805_0 : List ParaFault := [⟨"§ 3, stk. 2", "B20260071805 § 3, stk. 2", "stk_out_of_range"⟩, ⟨"§ 3, stk. 2", "B20260071805 § 3, stk. 3", "stk_out_of_range"⟩, ⟨"§ 3, stk. 2", "B20260071805 § 4, stk. 3", "stk_out_of_range"⟩, ⟨"§ 3, stk. 2", "B20260071805 § 4, stk. 4", "stk_out_of_range"⟩, ⟨"§ 3, stk. 2", "B20260071805 § 4, stk. 5", "stk_out_of_range"⟩, ⟨"§ 3, stk. 3", "B20260071805 § 3, stk. 2", "stk_out_of_range"⟩, ⟨"§ 3, stk. 3", "B20260071805 § 3, stk. 3", "stk_out_of_range"⟩, ⟨"§ 3, stk. 3", "B20260071805 § 3, stk. 4", "stk_out_of_range"⟩, ⟨"§ 3, stk. 3", "B20260071805 § 3, stk. 5", "stk_out_of_range"⟩, ⟨"§ 3, stk. 3", "B20260071805 § 4, stk. 3", "stk_out_of_range"⟩, ⟨"§ 3, stk. 3", "B20260071805 § 4, stk. 4", "stk_out_of_range"⟩, ⟨"§ 3, stk. 3", "B20260071805 § 4, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_B20260071805_0 : checkExtParaRefsTo DkLaw.D.B20260071805.law extRefs_B20260071805_0 = expectedExtFaults_B20260071805_0 := by decide +kernel

def extRefs_B20260115005_0 : List ExtParaRef := [⟨"§ 9", "B20260115005", "21", 0⟩, ⟨"§ 10", "B20260115005", "3", 0⟩]
def expectedExtFaults_B20260115005_0 : List ParaFault := []
theorem ext_verified_B20260115005_0 : checkExtParaRefsTo DkLaw.D.B20260115005.law extRefs_B20260115005_0 = expectedExtFaults_B20260115005_0 := by decide +kernel

end DkLaw.C.B20250025705
