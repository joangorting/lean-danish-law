import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20230069029
import DkLaw.D.A20240092729
import DkLaw.D.A20240114929
import DkLaw.D.A20250101729
import DkLaw.D.A20250109730
import DkLaw.D.A20260084229
import DkLaw.D.A20260096429
import DkLaw.D.B20170084405
import DkLaw.D.B20210052105
import DkLaw.D.B20230109805

namespace DkLaw.C.B20260098105
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 3", "A20160117829", "16", 1⟩, ⟨"§ 3", "A20160117829", "16 a", 0⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230069029", "6", 1⟩, ⟨"§ 2, stk. 1", "A20230069029", "1", 0⟩, ⟨"§ 4", "A20230069029", "8", 0⟩, ⟨"§ 4", "A20230069029", "11", 0⟩, ⟨"§ 4", "A20230069029", "26", 0⟩, ⟨"§ 4", "A20230069029", "28", 0⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 5", "A20240092729", "3", 0⟩, ⟨"§ 5", "A20240092729", "17", 1⟩, ⟨"§ 5", "A20240092729", "29 a", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 10", "A20240114929", "26", 0⟩, ⟨"§ 10", "A20240114929", "27", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 8", "A20250101729", "27", 0⟩, ⟨"§ 8", "A20250101729", "29", 0⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

def extRefs_A20250109730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250109730", "2", 0⟩]
def expectedExtFaults_A20250109730_0 : List ParaFault := []
theorem ext_verified_A20250109730_0 : checkExtParaRefsTo DkLaw.D.A20250109730.law extRefs_A20250109730_0 = expectedExtFaults_A20250109730_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260084229", "19", 0⟩, ⟨"§ 11, stk. 1", "A20260084229", "27", 1⟩, ⟨"§ 11, stk. 1", "A20260084229", "28", 3⟩, ⟨"§ 12, stk. 1", "A20260084229", "42", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"§ 9", "A20260096429", "8", 0⟩, ⟨"§ 9", "A20260096429", "50", 0⟩, ⟨"§ 9", "A20260096429", "71", 0⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

def extRefs_B20170084405_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "B20170084405", "2", 0⟩, ⟨"§ 12, stk. 2", "B20170084405", "4", 0⟩, ⟨"§ 12, stk. 2", "B20170084405", "20", 2⟩]
def expectedExtFaults_B20170084405_0 : List ParaFault := []
theorem ext_verified_B20170084405_0 : checkExtParaRefsTo DkLaw.D.B20170084405.law extRefs_B20170084405_0 = expectedExtFaults_B20170084405_0 := by decide +kernel

def extRefs_B20210052105_0 : List ExtParaRef := [⟨"§ 6", "B20210052105", "4", 1⟩, ⟨"§ 6", "B20210052105", "6", 0⟩, ⟨"§ 6", "B20210052105", "10", 1⟩, ⟨"§ 6", "B20210052105", "14", 1⟩, ⟨"§ 6", "B20210052105", "14", 2⟩]
def expectedExtFaults_B20210052105_0 : List ParaFault := []
theorem ext_verified_B20210052105_0 : checkExtParaRefsTo DkLaw.D.B20210052105.law extRefs_B20210052105_0 = expectedExtFaults_B20210052105_0 := by decide +kernel

def extRefs_B20230109805_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "B20230109805", "10", 0⟩]
def expectedExtFaults_B20230109805_0 : List ParaFault := []
theorem ext_verified_B20230109805_0 : checkExtParaRefsTo DkLaw.D.B20230109805.law extRefs_B20230109805_0 = expectedExtFaults_B20230109805_0 := by decide +kernel

end DkLaw.C.B20260098105
