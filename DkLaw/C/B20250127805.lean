import DkLaw.Basic
import DkLaw.D.A20240057229
import DkLaw.D.A20250109730
import DkLaw.D.A20250174129
import DkLaw.D.A20260044229
import DkLaw.D.A20260095329

namespace DkLaw.C.B20250127805
open DkLaw

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 20", "A20240057229", "20", 0⟩, ⟨"§ 28", "A20240057229", "58", 0⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20250109730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250109730", "2", 1⟩]
def expectedExtFaults_A20250109730_0 : List ParaFault := []
theorem ext_verified_A20250109730_0 : checkExtParaRefsTo DkLaw.D.A20250109730.law extRefs_A20250109730_0 = expectedExtFaults_A20250109730_0 := by decide +kernel

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 12", "A20250174129", "34", 2⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 16, stk. 2", "A20260044229", "2", 1⟩, ⟨"§ 16, stk. 3", "A20260044229", "2", 3⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 7", "A20260095329", "17", 1⟩, ⟨"§ 7", "A20260095329", "9 p", 1⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20250127805
