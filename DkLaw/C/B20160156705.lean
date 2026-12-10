import DkLaw.Basic
import DkLaw.D.A20190121729
import DkLaw.D.A20240092729
import DkLaw.D.A20240114929
import DkLaw.D.A20260084229
import DkLaw.D.B20240102705

namespace DkLaw.C.B20160156705
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20190121729", "48", 0⟩, ⟨"§ 1, stk. 2", "A20190121729", "50", 0⟩, ⟨"§ 8, stk. 1", "A20190121729", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20190121729", "70 b", 0⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20240092729", "3", 0⟩, ⟨"§ 8, stk. 1", "A20240092729", "65", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "70 b", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240114929", "20", 0⟩, ⟨"§ 7, stk. 1", "A20240114929", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "22", 6⟩, ⟨"Indledning (hjemmel)", "A20240114929", "74 c", 0⟩, ⟨"Indledning (hjemmel)", "A20240114929", "84", 2⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20260084229", "41", 0⟩, ⟨"§ 25, stk. 4", "A20260084229", "41 a", 0⟩, ⟨"§ 25, stk. 4", "A20260084229", "41 b", 0⟩, ⟨"§ 26, stk. 4", "A20260084229", "41 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "39", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "39", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "41 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "41 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20240102705_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "B20240102705", "3", 0⟩, ⟨"§ 4, stk. 3", "B20240102705", "30", 0⟩, ⟨"§ 4, stk. 3", "B20240102705", "18", 2⟩, ⟨"§ 6", "B20240102705", "30", 0⟩, ⟨"§ 6", "B20240102705", "18", 2⟩, ⟨"§ 12", "B20240102705", "21", 0⟩, ⟨"§ 13, stk. 1", "B20240102705", "21", 0⟩, ⟨"§ 18, stk. 1", "B20240102705", "21", 0⟩, ⟨"§ 18, stk. 2", "B20240102705", "30", 0⟩, ⟨"§ 19, stk. 1", "B20240102705", "21", 0⟩, ⟨"§ 23, stk. 1", "B20240102705", "21", 0⟩]
def expectedExtFaults_B20240102705_0 : List ParaFault := []
theorem ext_verified_B20240102705_0 : checkExtParaRefsTo DkLaw.D.B20240102705.law extRefs_B20240102705_0 = expectedExtFaults_B20240102705_0 := by decide +kernel

end DkLaw.C.B20160156705
