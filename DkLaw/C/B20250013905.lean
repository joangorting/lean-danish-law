import DkLaw.Basic
import DkLaw.D.A20170003429
import DkLaw.D.A20200011429

namespace DkLaw.C.B20250013905
open DkLaw

def extRefs_A20170003429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170003429", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20170003429", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20170003429", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20170003429", "16", 3⟩]
def expectedExtFaults_A20170003429_0 : List ParaFault := []
theorem ext_verified_A20170003429_0 : checkExtParaRefsTo DkLaw.D.A20170003429.law extRefs_A20170003429_0 = expectedExtFaults_A20170003429_0 := by decide +kernel

def extRefs_A20200011429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200011429", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "13", 3⟩]
def expectedExtFaults_A20200011429_0 : List ParaFault := []
theorem ext_verified_A20200011429_0 : checkExtParaRefsTo DkLaw.D.A20200011429.law extRefs_A20200011429_0 = expectedExtFaults_A20200011429_0 := by decide +kernel

end DkLaw.C.B20250013905
