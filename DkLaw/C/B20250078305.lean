import DkLaw.Basic
import DkLaw.D.A20170028730
import DkLaw.D.A20190155030
import DkLaw.D.A20230050030
import DkLaw.D.A20240028029
import DkLaw.D.A20260079329
import DkLaw.D.A20260096929

namespace DkLaw.C.B20250078305
open DkLaw

def extRefs_A20170028730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170028730", "19", 2⟩]
def expectedExtFaults_A20170028730_0 : List ParaFault := []
theorem ext_verified_A20170028730_0 : checkExtParaRefsTo DkLaw.D.A20170028730.law extRefs_A20170028730_0 = expectedExtFaults_A20170028730_0 := by decide +kernel

def extRefs_A20190155030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190155030", "13", 4⟩]
def expectedExtFaults_A20190155030_0 : List ParaFault := []
theorem ext_verified_A20190155030_0 : checkExtParaRefsTo DkLaw.D.A20190155030.law extRefs_A20190155030_0 = expectedExtFaults_A20190155030_0 := by decide +kernel

def extRefs_A20230050030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230050030", "7", 5⟩]
def expectedExtFaults_A20230050030_0 : List ParaFault := []
theorem ext_verified_A20230050030_0 : checkExtParaRefsTo DkLaw.D.A20230050030.law extRefs_A20230050030_0 = expectedExtFaults_A20230050030_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1", "A20240028029", "125", 0⟩, ⟨"§ 14, stk. 2", "A20240028029", "125", 0⟩, ⟨"Indledning (hjemmel)", "A20240028029", "190", 2⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260079329", "92", 2⟩, ⟨"§ 4, stk. 2", "A20260079329", "92", 3⟩, ⟨"§ 13", "A20260079329", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "92", 4⟩, ⟨"Indledning (hjemmel)", "A20260079329", "95", 1⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260079329 § 92, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260096929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260096929", "5", 2⟩]
def expectedExtFaults_A20260096929_0 : List ParaFault := []
theorem ext_verified_A20260096929_0 : checkExtParaRefsTo DkLaw.D.A20260096929.law extRefs_A20260096929_0 = expectedExtFaults_A20260096929_0 := by decide +kernel

end DkLaw.C.B20250078305
