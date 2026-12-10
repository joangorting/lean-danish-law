import DkLaw.Basic
import DkLaw.D.A20260084229
import DkLaw.D.A20260096429

namespace DkLaw.C.B20160167205
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20260084229", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20260084229", "27", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "46 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260096429", "50", 3⟩, ⟨"Indledning (hjemmel)", "A20260096429", "51", 0⟩, ⟨"Indledning (hjemmel)", "A20260096429", "88", 3⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

end DkLaw.C.B20160167205
