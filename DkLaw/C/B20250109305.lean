import DkLaw.Basic
import DkLaw.D.A20200011429
import DkLaw.D.A20230069029

namespace DkLaw.C.B20250109305
open DkLaw

def extRefs_A20200011429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200011429", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20200011429", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20200011429", "11", 2⟩]
def expectedExtFaults_A20200011429_0 : List ParaFault := []
theorem ext_verified_A20200011429_0 : checkExtParaRefsTo DkLaw.D.A20200011429.law extRefs_A20200011429_0 = expectedExtFaults_A20200011429_0 := by decide +kernel

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230069029", "29", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 4⟩, ⟨"Indledning (hjemmel)", "A20230069029", "46", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "59", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "61", 2⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

end DkLaw.C.B20250109305
