import DkLaw.Basic
import DkLaw.D.A20200011529
import DkLaw.D.A20220120329
import DkLaw.D.A20240006029
import DkLaw.D.A20240006229
import DkLaw.D.A20240006429
import DkLaw.D.A20250003229

namespace DkLaw.C.B20210093805
open DkLaw

def extRefs_A20200011529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200011529", "1", 1⟩]
def expectedExtFaults_A20200011529_0 : List ParaFault := []
theorem ext_verified_A20200011529_0 : checkExtParaRefsTo DkLaw.D.A20200011529.law extRefs_A20200011529_0 = expectedExtFaults_A20200011529_0 := by decide +kernel

def extRefs_A20220120329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220120329", "13", 1⟩, ⟨"Indledning (hjemmel)", "A20220120329", "24", 2⟩]
def expectedExtFaults_A20220120329_0 : List ParaFault := []
theorem ext_verified_A20220120329_0 : checkExtParaRefsTo DkLaw.D.A20220120329.law extRefs_A20220120329_0 = expectedExtFaults_A20220120329_0 := by decide +kernel

def extRefs_A20240006029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006029", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20240006029", "6", 2⟩]
def expectedExtFaults_A20240006029_0 : List ParaFault := []
theorem ext_verified_A20240006029_0 : checkExtParaRefsTo DkLaw.D.A20240006029.law extRefs_A20240006029_0 = expectedExtFaults_A20240006029_0 := by decide +kernel

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20240006429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006429", "35", 0⟩, ⟨"Indledning (hjemmel)", "A20240006429", "38", 4⟩]
def expectedExtFaults_A20240006429_0 : List ParaFault := []
theorem ext_verified_A20240006429_0 : checkExtParaRefsTo DkLaw.D.A20240006429.law extRefs_A20240006429_0 = expectedExtFaults_A20240006429_0 := by decide +kernel

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20210093805
