import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20250045729
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229
import DkLaw.D.B20240078705

namespace DkLaw.C.B20230093405
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "33", 5⟩, ⟨"Indledning (hjemmel)", "A20230071930", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "78", 5⟩, ⟨"Indledning (hjemmel)", "A20230071930", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "89", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "809", 0⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250129829", "785", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 1, stk. 2", "A20250129829 § 785, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 3", "A20260098229", "78", 2⟩, ⟨"§ 6", "A20260098229", "79 a", 2⟩, ⟨"§ 8", "A20260098229", "66", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := [⟨"§ 6", "A20260098229 § 79 a", "missing_para"⟩]
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_B20240078705_0 : List ExtParaRef := [⟨"§ 5", "B20240078705", "10", 0⟩]
def expectedExtFaults_B20240078705_0 : List ParaFault := []
theorem ext_verified_B20240078705_0 : checkExtParaRefsTo DkLaw.D.B20240078705.law extRefs_B20240078705_0 = expectedExtFaults_B20240078705_0 := by decide +kernel

end DkLaw.C.B20230093405
