import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20250045729
import DkLaw.D.A20260098229
import DkLaw.D.B20230090705

namespace DkLaw.C.B20230093505
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "109", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "809", 0⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "106", 0⟩, ⟨"§ 1, stk. 1", "A20260098229", "107", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "18", 3⟩, ⟨"§ 3, stk. 1", "A20260098229", "111", 3⟩, ⟨"§ 4", "A20260098229", "106", 0⟩, ⟨"§ 4", "A20260098229", "107", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_B20230090705_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "B20230090705", "7", 0⟩]
def expectedExtFaults_B20230090705_0 : List ParaFault := []
theorem ext_verified_B20230090705_0 : checkExtParaRefsTo DkLaw.D.B20230090705.law extRefs_B20230090705_0 = expectedExtFaults_B20230090705_0 := by decide +kernel

end DkLaw.C.B20230093505
