import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250120029
import DkLaw.D.A20260084229

namespace DkLaw.C.B20260085105
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140043329", "1", 3⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250120029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250120029", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "30 c", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "38 f", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "43", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "43", 2⟩, ⟨"Indledning (hjemmel)", "A20250120029", "43", 3⟩, ⟨"Indledning (hjemmel)", "A20250120029", "45", 1⟩, ⟨"Indledning (hjemmel)", "A20250120029", "46", 0⟩, ⟨"Indledning (hjemmel)", "A20250120029", "59", 4⟩]
def expectedExtFaults_A20250120029_0 : List ParaFault := []
theorem ext_verified_A20250120029_0 : checkExtParaRefsTo DkLaw.D.A20250120029.law extRefs_A20250120029_0 = expectedExtFaults_A20250120029_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260084229", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "45", 10⟩, ⟨"Indledning (hjemmel)", "A20260084229", "45", 11⟩, ⟨"Indledning (hjemmel)", "A20260084229", "48 d", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "51", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "51", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "51", 6⟩, ⟨"Indledning (hjemmel)", "A20260084229", "51 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "51 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "51 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "51 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 d", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 e", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20260085105
