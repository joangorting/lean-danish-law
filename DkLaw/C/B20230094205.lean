import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20250045729
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229
import DkLaw.D.B20250090005

namespace DkLaw.C.B20230094205
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "36", 3⟩, ⟨"Indledning (hjemmel)", "A20230071930", "36", 4⟩, ⟨"Indledning (hjemmel)", "A20230071930", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "809", 0⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250129829", "805", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "36", 1⟩, ⟨"§ 1, stk. 1", "A20260098229", "36", 2⟩, ⟨"§ 1, stk. 3", "A20260098229", "36", 0⟩, ⟨"§ 15", "A20260098229", "74", 0⟩, ⟨"§ 29, stk. 1", "A20260098229", "73", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_B20250090005_0 : List ExtParaRef := [⟨"§ 15", "B20250090005", "92", 0⟩]
def expectedExtFaults_B20250090005_0 : List ParaFault := []
theorem ext_verified_B20250090005_0 : checkExtParaRefsTo DkLaw.D.B20250090005.law extRefs_B20250090005_0 = expectedExtFaults_B20250090005_0 := by decide +kernel

end DkLaw.C.B20230094205
