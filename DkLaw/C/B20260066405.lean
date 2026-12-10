import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20230069029
import DkLaw.D.A20230069229
import DkLaw.D.A20240057229
import DkLaw.D.A20240092729
import DkLaw.D.A20240114929
import DkLaw.D.A20240123029
import DkLaw.D.A20250101729
import DkLaw.D.A20250109730
import DkLaw.D.A20260084229
import DkLaw.D.A20260096429
import DkLaw.D.B20170084405
import DkLaw.D.B20210052105
import DkLaw.D.B20230109805

namespace DkLaw.C.B20260066405
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20160117829", "16", 1⟩, ⟨"§ 4, stk. 1", "A20160117829", "16 a", 0⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230069029", "6", 1⟩, ⟨"§ 2, stk. 1", "A20230069029", "1", 0⟩, ⟨"§ 5", "A20230069029", "8", 0⟩, ⟨"§ 5", "A20230069029", "13", 0⟩, ⟨"§ 22", "A20230069029", "28", 0⟩, ⟨"§ 30", "A20230069029", "28", 0⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

def extRefs_A20230069229_0 : List ExtParaRef := [⟨"§ 27", "A20230069229", "36", 6⟩, ⟨"§ 27", "A20230069229", "48", 0⟩, ⟨"§ 36", "A20230069229", "36", 6⟩, ⟨"§ 36", "A20230069229", "48", 0⟩]
def expectedExtFaults_A20230069229_0 : List ParaFault := []
theorem ext_verified_A20230069229_0 : checkExtParaRefsTo DkLaw.D.A20230069229.law extRefs_A20230069229_0 = expectedExtFaults_A20230069229_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 3", "A20240057229", "35", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 6", "A20240092729", "17", 1⟩, ⟨"§ 14", "A20240092729", "3", 0⟩, ⟨"§ 14", "A20240092729", "23", 1⟩, ⟨"§ 14", "A20240092729", "23", 2⟩, ⟨"§ 14", "A20240092729", "24", 1⟩, ⟨"§ 14", "A20240092729", "29 a", 0⟩, ⟨"§ 23", "A20240092729", "3", 0⟩, ⟨"§ 23", "A20240092729", "16", 1⟩, ⟨"§ 23", "A20240092729", "29 a", 0⟩, ⟨"§ 31", "A20240092729", "18", 1⟩, ⟨"§ 31", "A20240092729", "29 a", 1⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 11", "A20240114929", "26", 0⟩, ⟨"§ 11", "A20240114929", "27", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20240123029_0 : List ExtParaRef := [⟨"§ 26", "A20240123029", "7", 1⟩, ⟨"§ 26", "A20240123029", "7", 2⟩, ⟨"§ 26", "A20240123029", "7", 3⟩, ⟨"§ 35", "A20240123029", "7", 1⟩, ⟨"§ 35", "A20240123029", "7", 2⟩, ⟨"§ 35", "A20240123029", "7", 3⟩]
def expectedExtFaults_A20240123029_0 : List ParaFault := []
theorem ext_verified_A20240123029_0 : checkExtParaRefsTo DkLaw.D.A20240123029.law extRefs_A20240123029_0 = expectedExtFaults_A20240123029_0 := by decide +kernel

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 9", "A20250101729", "27", 0⟩, ⟨"§ 9", "A20250101729", "29", 0⟩, ⟨"§ 17", "A20250101729", "29 a", 1⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

def extRefs_A20250109730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250109730", "2", 0⟩]
def expectedExtFaults_A20250109730_0 : List ParaFault := []
theorem ext_verified_A20250109730_0 : checkExtParaRefsTo DkLaw.D.A20250109730.law extRefs_A20250109730_0 = expectedExtFaults_A20250109730_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20260084229", "19", 0⟩, ⟨"§ 12, stk. 1", "A20260084229", "27", 1⟩, ⟨"§ 12, stk. 1", "A20260084229", "28", 1⟩, ⟨"§ 12, stk. 2", "A20260084229", "19", 0⟩, ⟨"§ 12, stk. 2", "A20260084229", "27", 1⟩, ⟨"§ 12, stk. 2", "A20260084229", "28", 1⟩, ⟨"§ 13, stk. 1", "A20260084229", "42", 0⟩, ⟨"§ 19", "A20260084229", "33", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"§ 10", "A20260096429", "71", 0⟩, ⟨"§ 18", "A20260096429", "50", 0⟩, ⟨"§ 34", "A20260096429", "50", 0⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

def extRefs_B20170084405_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "B20170084405", "2", 0⟩, ⟨"§ 13, stk. 2", "B20170084405", "4", 0⟩, ⟨"§ 13, stk. 2", "B20170084405", "20", 2⟩]
def expectedExtFaults_B20170084405_0 : List ParaFault := []
theorem ext_verified_B20170084405_0 : checkExtParaRefsTo DkLaw.D.B20170084405.law extRefs_B20170084405_0 = expectedExtFaults_B20170084405_0 := by decide +kernel

def extRefs_B20210052105_0 : List ExtParaRef := [⟨"§ 8", "B20210052105", "4", 1⟩, ⟨"§ 8", "B20210052105", "6", 0⟩, ⟨"§ 8", "B20210052105", "10", 1⟩, ⟨"§ 16", "B20210052105", "14", 1⟩, ⟨"§ 16", "B20210052105", "14", 2⟩, ⟨"§ 25", "B20210052105", "14", 1⟩, ⟨"§ 33", "B20210052105", "14", 1⟩]
def expectedExtFaults_B20210052105_0 : List ParaFault := []
theorem ext_verified_B20210052105_0 : checkExtParaRefsTo DkLaw.D.B20210052105.law extRefs_B20210052105_0 = expectedExtFaults_B20210052105_0 := by decide +kernel

def extRefs_B20230109805_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "B20230109805", "6", 0⟩, ⟨"§ 2, stk. 2", "B20230109805", "10", 0⟩, ⟨"§ 2, stk. 3", "B20230109805", "6", 0⟩, ⟨"§ 2, stk. 4", "B20230109805", "10", 0⟩]
def expectedExtFaults_B20230109805_0 : List ParaFault := []
theorem ext_verified_B20230109805_0 : checkExtParaRefsTo DkLaw.D.B20230109805.law extRefs_B20230109805_0 = expectedExtFaults_B20230109805_0 := by decide +kernel

end DkLaw.C.B20260066405
