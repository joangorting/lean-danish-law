import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20240142029
import DkLaw.D.A20260084229

namespace DkLaw.C.B20210127705
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140043329", "1", 3⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20240142029_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20240142029", "3", 0⟩]
def expectedExtFaults_A20240142029_0 : List ParaFault := []
theorem ext_verified_A20240142029_0 : checkExtParaRefsTo DkLaw.D.A20240142029.law extRefs_A20240142029_0 = expectedExtFaults_A20240142029_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20260084229", "88", 3⟩, ⟨"§ 13, stk. 2", "A20260084229", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "8", 6⟩, ⟨"Indledning (hjemmel)", "A20260084229", "8 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "8 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 e", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "88", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20210127705
