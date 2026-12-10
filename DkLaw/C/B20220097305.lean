import DkLaw.Basic
import DkLaw.D.A20250154229
import DkLaw.D.A20260043229
import DkLaw.D.A20260046329
import DkLaw.D.A20260046429

namespace DkLaw.C.B20220097305
open DkLaw

def extRefs_A20250154229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250154229", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20250154229", "14", 2⟩]
def expectedExtFaults_A20250154229_0 : List ParaFault := []
theorem ext_verified_A20250154229_0 : checkExtParaRefsTo DkLaw.D.A20250154229.law extRefs_A20250154229_0 = expectedExtFaults_A20250154229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260043229", "72 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260046329", "39", 4⟩, ⟨"Indledning (hjemmel)", "A20260046329", "152", 7⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260046429", "62", 3⟩, ⟨"Indledning (hjemmel)", "A20260046429", "180 i", 0⟩, ⟨"Indledning (hjemmel)", "A20260046429", "255", 1⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.B20220097305
