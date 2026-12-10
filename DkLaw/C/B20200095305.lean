import DkLaw.Basic
import DkLaw.D.A20220120329
import DkLaw.D.A20240006229
import DkLaw.D.A20250003229

namespace DkLaw.C.B20200095305
open DkLaw

def extRefs_A20220120329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220120329", "15 a", 1⟩, ⟨"Indledning (hjemmel)", "A20220120329", "15 a", 2⟩, ⟨"Indledning (hjemmel)", "A20220120329", "20 a", 0⟩]
def expectedExtFaults_A20220120329_0 : List ParaFault := []
theorem ext_verified_A20220120329_0 : checkExtParaRefsTo DkLaw.D.A20220120329.law extRefs_A20220120329_0 = expectedExtFaults_A20220120329_0 := by decide +kernel

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "57 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "66 a", 2⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250003229", "56 c", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "59 a", 2⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20200095305
