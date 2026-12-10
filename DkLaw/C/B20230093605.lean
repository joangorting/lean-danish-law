import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20250045729
import DkLaw.D.A20260098229
import DkLaw.D.B20230112905

namespace DkLaw.C.B20230093605
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "74", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "809", 0⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1", "A20260098229", "74", 1⟩, ⟨"§ 2, stk. 1", "A20260098229", "74", 1⟩, ⟨"§ 4, stk. 1", "A20260098229", "74", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_B20230112905_0 : List ExtParaRef := [⟨"§ 3", "B20230112905", "5", 0⟩, ⟨"§ 3", "B20230112905", "9", 0⟩]
def expectedExtFaults_B20230112905_0 : List ParaFault := []
theorem ext_verified_B20230112905_0 : checkExtParaRefsTo DkLaw.D.B20230112905.law extRefs_B20230112905_0 = expectedExtFaults_B20230112905_0 := by decide +kernel

end DkLaw.C.B20230093605
