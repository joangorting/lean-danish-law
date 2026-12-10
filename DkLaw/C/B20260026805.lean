import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20240057229
import DkLaw.D.A20250101729
import DkLaw.D.A20250109730
import DkLaw.D.A20260084229

namespace DkLaw.C.B20260026805
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 3", "A20160117829", "16", 1⟩, ⟨"§ 3", "A20160117829", "16 a", 0⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2", "A20240057229", "35", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 4", "A20250101729", "27", 0⟩, ⟨"§ 4", "A20250101729", "29", 0⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

def extRefs_A20250109730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250109730", "2", 0⟩]
def expectedExtFaults_A20250109730_0 : List ParaFault := []
theorem ext_verified_A20250109730_0 : checkExtParaRefsTo DkLaw.D.A20250109730.law extRefs_A20250109730_0 = expectedExtFaults_A20250109730_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260084229", "19", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20260026805
