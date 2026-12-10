import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20260098229
import DkLaw.D.B20240078705

namespace DkLaw.C.B20240078505
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "50 c", 2⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230071930 § 50 c", "missing_para"⟩]
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260098229", "21", 1⟩, ⟨"§ 3, stk. 1", "A20260098229", "22", 0⟩, ⟨"§ 3, stk. 1", "A20260098229", "23", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_B20240078705_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "B20240078705", "42", 2⟩, ⟨"§ 2, stk. 1", "B20240078705", "42", 3⟩, ⟨"§ 6", "B20240078705", "25", 0⟩, ⟨"§ 6", "B20240078705", "26", 1⟩, ⟨"§ 6", "B20240078705", "26", 3⟩, ⟨"§ 6", "B20240078705", "26", 4⟩, ⟨"§ 6", "B20240078705", "28", 0⟩, ⟨"§ 6", "B20240078705", "44", 0⟩, ⟨"§ 6", "B20240078705", "47", 0⟩]
def expectedExtFaults_B20240078705_0 : List ParaFault := []
theorem ext_verified_B20240078705_0 : checkExtParaRefsTo DkLaw.D.B20240078705.law extRefs_B20240078705_0 = expectedExtFaults_B20240078705_0 := by decide +kernel

end DkLaw.C.B20240078505
