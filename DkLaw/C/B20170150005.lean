import DkLaw.Basic
import DkLaw.D.A20240123029
import DkLaw.D.A20260084229
import DkLaw.D.B20240102705

namespace DkLaw.C.B20170150005
open DkLaw

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20240123029", "10", 0⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 3", "A20260084229", "83 c", 0⟩, ⟨"§ 6, stk. 1", "A20260084229", "33", 1⟩, ⟨"§ 14", "A20260084229", "71", 0⟩, ⟨"§ 16, stk. 1", "A20260084229", "41", 1⟩, ⟨"§ 22, stk. 3", "A20260084229", "41", 0⟩, ⟨"§ 22, stk. 3", "A20260084229", "41 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "34", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "37 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "37 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "37 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "39", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "39", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "39 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "41 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "41 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "41 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "41 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "41 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "46 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "74", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20240102705_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "B20240102705", "6", 4⟩]
def expectedExtFaults_B20240102705_0 : List ParaFault := []
theorem ext_verified_B20240102705_0 : checkExtParaRefsTo DkLaw.D.B20240102705.law extRefs_B20240102705_0 = expectedExtFaults_B20240102705_0 := by decide +kernel

end DkLaw.C.B20170150005
