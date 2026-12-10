import DkLaw.Basic
import DkLaw.D.A20100153130
import DkLaw.D.A20250101729
import DkLaw.D.A20250174730

namespace DkLaw.C.B20260093705
open DkLaw

def extRefs_A20100153130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20100153130", "7", 3⟩]
def expectedExtFaults_A20100153130_0 : List ParaFault := []
theorem ext_verified_A20100153130_0 : checkExtParaRefsTo DkLaw.D.A20100153130.law extRefs_A20100153130_0 = expectedExtFaults_A20100153130_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250101729", "12", 0⟩, ⟨"§ 2, stk. 1", "A20250101729", "14", 1⟩, ⟨"§ 2, stk. 2", "A20250101729", "14", 1⟩, ⟨"§ 2, stk. 2", "A20250101729", "13", 1⟩, ⟨"§ 4", "A20250101729", "14", 1⟩, ⟨"§ 5, stk. 1", "A20250101729", "14", 1⟩, ⟨"§ 6", "A20250101729", "14", 1⟩, ⟨"§ 10, stk. 1", "A20250101729", "13 a", 0⟩, ⟨"§ 10, stk. 3", "A20250101729", "13 c", 1⟩, ⟨"§ 10, stk. 3", "A20250101729", "13 c", 2⟩, ⟨"§ 10, stk. 4", "A20250101729", "13 c", 1⟩, ⟨"§ 10, stk. 4", "A20250101729", "13 c", 2⟩, ⟨"§ 11, stk. 1", "A20250101729", "13 b", 1⟩, ⟨"§ 11, stk. 1", "A20250101729", "13 b", 2⟩, ⟨"§ 18, stk. 1", "A20250101729", "13 b", 3⟩, ⟨"§ 18, stk. 1", "A20250101729", "13 b", 4⟩, ⟨"§ 18, stk. 2", "A20250101729", "14", 1⟩, ⟨"§ 19", "A20250101729", "17 b", 1⟩, ⟨"§ 27, stk. 1", "A20250101729", "2", 0⟩, ⟨"§ 27, stk. 1", "A20250101729", "14", 1⟩, ⟨"§ 28", "A20250101729", "13 c", 1⟩, ⟨"§ 28", "A20250101729", "14", 1⟩, ⟨"§ 30, stk. 1", "A20250101729", "32", 1⟩, ⟨"§ 32, stk. 1", "A20250101729", "13 c", 2⟩, ⟨"§ 32, stk. 2", "A20250101729", "13 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250101729", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20250101729", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20250101729", "13 b", 8⟩, ⟨"Indledning (hjemmel)", "A20250101729", "13 c", 3⟩, ⟨"Indledning (hjemmel)", "A20250101729", "13 d", 3⟩, ⟨"Indledning (hjemmel)", "A20250101729", "14", 6⟩, ⟨"Indledning (hjemmel)", "A20250101729", "14 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250101729", "17 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250101729", "32", 2⟩, ⟨"Indledning (hjemmel)", "A20250101729", "38", 2⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

def extRefs_A20250174730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250174730", "3", 2⟩]
def expectedExtFaults_A20250174730_0 : List ParaFault := []
theorem ext_verified_A20250174730_0 : checkExtParaRefsTo DkLaw.D.A20250174730.law extRefs_A20250174730_0 = expectedExtFaults_A20250174730_0 := by decide +kernel

end DkLaw.C.B20260093705
