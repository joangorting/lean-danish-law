import DkLaw.Basic
import DkLaw.D.A20140006929
import DkLaw.D.A20220022129

namespace DkLaw.C.B20130139605
open DkLaw

def extRefs_A20140006929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140006929", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20140006929", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20140006929", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20140006929", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20140006929", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20140006929", "24", 6⟩, ⟨"Indledning (hjemmel)", "A20140006929", "25", 6⟩]
def expectedExtFaults_A20140006929_0 : List ParaFault := []
theorem ext_verified_A20140006929_0 : checkExtParaRefsTo DkLaw.D.A20140006929.law extRefs_A20140006929_0 = expectedExtFaults_A20140006929_0 := by decide +kernel

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "3", 1⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

end DkLaw.C.B20130139605
