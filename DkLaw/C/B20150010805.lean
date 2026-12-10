import DkLaw.Basic
import DkLaw.D.A20250026529
import DkLaw.D.A20250099529
import DkLaw.D.A20250124329
import DkLaw.D.A20260084229

namespace DkLaw.C.B20150010805
open DkLaw

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 2", "A20250026529", "2", 1⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20250099529", "8", 0⟩, ⟨"§ 4, stk. 2", "A20250099529", "8 a", 0⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250124329", "2", 11⟩, ⟨"Indledning (hjemmel)", "A20250124329", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20250124329", "4", 4⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1", "A20260084229", "28", 4⟩, ⟨"§ 1", "A20260084229", "30", 1⟩, ⟨"§ 3, stk. 1", "A20260084229", "28", 4⟩, ⟨"§ 3, stk. 1", "A20260084229", "30", 1⟩, ⟨"§ 4, stk. 4", "A20260084229", "28", 4⟩, ⟨"§ 4, stk. 4", "A20260084229", "30", 1⟩, ⟨"§ 5, stk. 1", "A20260084229", "28", 4⟩, ⟨"§ 5, stk. 1", "A20260084229", "30", 1⟩, ⟨"§ 5, stk. 3", "A20260084229", "28", 4⟩, ⟨"§ 6, stk. 1", "A20260084229", "28", 4⟩, ⟨"§ 6, stk. 1", "A20260084229", "30", 1⟩, ⟨"§ 6, stk. 4", "A20260084229", "28", 4⟩, ⟨"§ 6, stk. 4", "A20260084229", "30", 1⟩, ⟨"§ 8, stk. 8", "A20260084229", "28", 4⟩, ⟨"§ 9, stk. 2", "A20260084229", "28", 4⟩, ⟨"§ 9, stk. 2", "A20260084229", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "29", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20150010805
