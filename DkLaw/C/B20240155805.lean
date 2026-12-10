import DkLaw.Basic
import DkLaw.D.A20250153929
import DkLaw.D.A20250154329
import DkLaw.D.A20260042729
import DkLaw.D.A20260044529
import DkLaw.D.A20260046329
import DkLaw.D.A20260046829

namespace DkLaw.C.B20240155805
open DkLaw

def extRefs_A20250153929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250153929", "8 a", 2⟩]
def expectedExtFaults_A20250153929_0 : List ParaFault := []
theorem ext_verified_A20250153929_0 : checkExtParaRefsTo DkLaw.D.A20250153929.law extRefs_A20250153929_0 = expectedExtFaults_A20250153929_0 := by decide +kernel

def extRefs_A20250154329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250154329", "12", 2⟩]
def expectedExtFaults_A20250154329_0 : List ParaFault := []
theorem ext_verified_A20250154329_0 : checkExtParaRefsTo DkLaw.D.A20250154329.law extRefs_A20250154329_0 = expectedExtFaults_A20250154329_0 := by decide +kernel

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260042729", "8", 2⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260044529", "29", 2⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

def extRefs_A20260046329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260046329", "42", 2⟩]
def expectedExtFaults_A20260046329_0 : List ParaFault := []
theorem ext_verified_A20260046329_0 : checkExtParaRefsTo DkLaw.D.A20260046329.law extRefs_A20260046329_0 = expectedExtFaults_A20260046329_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260046829", "18", 3⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.B20240155805
