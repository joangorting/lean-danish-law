import DkLaw.Basic
import DkLaw.D.A20070078829
import DkLaw.D.A20150153229
import DkLaw.D.A20230063929
import DkLaw.D.A20230068529
import DkLaw.D.A20240092729
import DkLaw.D.A20250024529

namespace DkLaw.C.B20200026905
open DkLaw

def extRefs_A20070078829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20070078829", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20070078829", "6", 2⟩]
def expectedExtFaults_A20070078829_0 : List ParaFault := []
theorem ext_verified_A20070078829_0 : checkExtParaRefsTo DkLaw.D.A20070078829.law extRefs_A20070078829_0 = expectedExtFaults_A20070078829_0 := by decide +kernel

def extRefs_A20150153229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20150153229", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20150153229", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20150153229", "17", 2⟩]
def expectedExtFaults_A20150153229_0 : List ParaFault := []
theorem ext_verified_A20150153229_0 : checkExtParaRefsTo DkLaw.D.A20150153229.law extRefs_A20150153229_0 = expectedExtFaults_A20150153229_0 := by decide +kernel

def extRefs_A20230063929_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20230063929", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20230063929", "49", 3⟩]
def expectedExtFaults_A20230063929_0 : List ParaFault := []
theorem ext_verified_A20230063929_0 : checkExtParaRefsTo DkLaw.D.A20230063929.law extRefs_A20230063929_0 = expectedExtFaults_A20230063929_0 := by decide +kernel

def extRefs_A20230068529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230068529", "27", 1⟩, ⟨"Indledning (hjemmel)", "A20230068529", "27", 2⟩]
def expectedExtFaults_A20230068529_0 : List ParaFault := []
theorem ext_verified_A20230068529_0 : checkExtParaRefsTo DkLaw.D.A20230068529.law extRefs_A20230068529_0 = expectedExtFaults_A20230068529_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240092729", "70", 1⟩, ⟨"Indledning (hjemmel)", "A20240092729", "70", 2⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20250024529_0 : List ExtParaRef := [⟨"§ 31", "A20250024529", "19 a", 0⟩, ⟨"§ 31", "A20250024529", "19 c", 0⟩, ⟨"§ 31", "A20250024529", "19 d", 1⟩, ⟨"§ 31", "A20250024529", "19 d", 4⟩, ⟨"§ 31", "A20250024529", "19 e", 0⟩, ⟨"§ 31", "A20250024529", "19 g", 4⟩, ⟨"§ 31", "A20250024529", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20250024529", "18 c", 1⟩]
def expectedExtFaults_A20250024529_0 : List ParaFault := []
theorem ext_verified_A20250024529_0 : checkExtParaRefsTo DkLaw.D.A20250024529.law extRefs_A20250024529_0 = expectedExtFaults_A20250024529_0 := by decide +kernel

end DkLaw.C.B20200026905
