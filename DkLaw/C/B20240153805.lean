import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20250026529
import DkLaw.D.A20250124329
import DkLaw.D.A20260084229

namespace DkLaw.C.B20240153805
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20140045929", "5", 1⟩, ⟨"§ 4, stk. 2", "A20140045929", "9 b", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 2", "A20250026529", "2", 1⟩, ⟨"§ 12, stk. 2", "A20250026529", "19", 4⟩, ⟨"§ 12, stk. 3", "A20250026529", "18", 0⟩, ⟨"§ 12, stk. 3", "A20250026529", "11", 1⟩, ⟨"§ 12, stk. 6", "A20250026529", "21", 0⟩, ⟨"§ 15, stk. 1", "A20250026529", "2", 1⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"§ 3", "A20250124329", "2 a", 8⟩, ⟨"§ 3", "A20250124329", "3", 1⟩, ⟨"§ 9, stk. 3", "A20250124329", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20250124329", "1", 10⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3", 8⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3 a", 3⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3 b", 4⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3 b", 5⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3 b", 6⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3 b", 7⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3 c", 0⟩, ⟨"Indledning (hjemmel)", "A20250124329", "3 d", 0⟩, ⟨"Indledning (hjemmel)", "A20250124329", "8 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250124329", "10 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250124329", "10 c", 2⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20260084229", "3", 0⟩, ⟨"§ 18, stk. 2", "A20260084229", "3", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20240153805
