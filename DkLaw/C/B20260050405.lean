import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20240057229
import DkLaw.D.A20240092729
import DkLaw.D.A20250101729
import DkLaw.D.A20250109730
import DkLaw.D.A20260084229
import DkLaw.D.A20260096429
import DkLaw.D.B20170084405
import DkLaw.D.B20210052105

namespace DkLaw.C.B20260050405
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 3", "A20160117829", "16", 1⟩, ⟨"§ 3", "A20160117829", "16 a", 0⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 2", "A20240057229", "35", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 4", "A20240092729", "17", 1⟩, ⟨"§ 4", "A20240092729", "29 a", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 7", "A20250101729", "27", 0⟩, ⟨"§ 7", "A20250101729", "29", 0⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

def extRefs_A20250109730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250109730", "2", 0⟩]
def expectedExtFaults_A20250109730_0 : List ParaFault := []
theorem ext_verified_A20250109730_0 : checkExtParaRefsTo DkLaw.D.A20250109730.law extRefs_A20250109730_0 = expectedExtFaults_A20250109730_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20260084229", "27", 1⟩, ⟨"§ 9, stk. 1", "A20260084229", "28", 1⟩, ⟨"§ 10, stk. 1", "A20260084229", "42", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"§ 8", "A20260096429", "71", 0⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

def extRefs_B20170084405_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "B20170084405", "2", 0⟩, ⟨"§ 10, stk. 2", "B20170084405", "4", 0⟩, ⟨"§ 10, stk. 2", "B20170084405", "20", 2⟩]
def expectedExtFaults_B20170084405_0 : List ParaFault := []
theorem ext_verified_B20170084405_0 : checkExtParaRefsTo DkLaw.D.B20170084405.law extRefs_B20170084405_0 = expectedExtFaults_B20170084405_0 := by decide +kernel

def extRefs_B20210052105_0 : List ExtParaRef := [⟨"§ 6", "B20210052105", "4", 1⟩, ⟨"§ 6", "B20210052105", "6", 0⟩, ⟨"§ 6", "B20210052105", "10", 1⟩]
def expectedExtFaults_B20210052105_0 : List ParaFault := []
theorem ext_verified_B20210052105_0 : checkExtParaRefsTo DkLaw.D.B20210052105.law extRefs_B20210052105_0 = expectedExtFaults_B20210052105_0 := by decide +kernel

end DkLaw.C.B20260050405
