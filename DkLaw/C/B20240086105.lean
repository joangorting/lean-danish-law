import DkLaw.Basic
import DkLaw.D.A20140006929
import DkLaw.D.A20220022129
import DkLaw.D.A20250100129
import DkLaw.D.A20260011929

namespace DkLaw.C.B20240086105
open DkLaw

def extRefs_A20140006929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140006929", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20140006929", "18 a", 2⟩]
def expectedExtFaults_A20140006929_0 : List ParaFault := []
theorem ext_verified_A20140006929_0 : checkExtParaRefsTo DkLaw.D.A20140006929.law extRefs_A20140006929_0 = expectedExtFaults_A20140006929_0 := by decide +kernel

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "3", 1⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

def extRefs_A20250100129_0 : List ExtParaRef := [⟨"§ 13", "A20250100129", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "24 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "24 d", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "24 f", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250100129", "25 b", 2⟩]
def expectedExtFaults_A20250100129_0 : List ParaFault := []
theorem ext_verified_A20250100129_0 : checkExtParaRefsTo DkLaw.D.A20250100129.law extRefs_A20250100129_0 = expectedExtFaults_A20250100129_0 := by decide +kernel

def extRefs_A20260011929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011929", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "45", 2⟩]
def expectedExtFaults_A20260011929_0 : List ParaFault := []
theorem ext_verified_A20260011929_0 : checkExtParaRefsTo DkLaw.D.A20260011929.law extRefs_A20260011929_0 = expectedExtFaults_A20260011929_0 := by decide +kernel

end DkLaw.C.B20240086105
