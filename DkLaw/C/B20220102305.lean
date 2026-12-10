import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229
import DkLaw.D.B20250090005
import DkLaw.D.B20260098705

namespace DkLaw.C.B20220102305
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250129829", "773", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "776", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "36", 1⟩, ⟨"§ 1, stk. 1", "A20260098229", "36", 2⟩, ⟨"§ 1, stk. 3", "A20260098229", "36", 0⟩, ⟨"§ 21, stk. 1", "A20260098229", "74", 0⟩, ⟨"§ 35, stk. 1", "A20260098229", "73", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "36", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "36", 4⟩, ⟨"Indledning (hjemmel)", "A20260098229", "67", 1⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_B20250090005_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "B20250090005", "92", 0⟩]
def expectedExtFaults_B20250090005_0 : List ParaFault := []
theorem ext_verified_B20250090005_0 : checkExtParaRefsTo DkLaw.D.B20250090005.law extRefs_B20250090005_0 = expectedExtFaults_B20250090005_0 := by decide +kernel

def extRefs_B20260098705_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "B20260098705", "7", 1⟩]
def expectedExtFaults_B20260098705_0 : List ParaFault := []
theorem ext_verified_B20260098705_0 : checkExtParaRefsTo DkLaw.D.B20260098705.law extRefs_B20260098705_0 = expectedExtFaults_B20260098705_0 := by decide +kernel

end DkLaw.C.B20220102305
