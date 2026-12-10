import DkLaw.Basic
import DkLaw.D.A20100084929
import DkLaw.D.A20140045929
import DkLaw.D.A20160117829
import DkLaw.D.A20230069029
import DkLaw.D.A20240011629
import DkLaw.D.A20240043529
import DkLaw.D.A20240057229
import DkLaw.D.A20240092729
import DkLaw.D.A20240105029

namespace DkLaw.C.A20240131429
open DkLaw

def extRefs_A20100084929_0 : List ExtParaRef := [⟨"§ 4, stk. 8", "A20100084929", "2", 3⟩]
def expectedExtFaults_A20100084929_0 : List ParaFault := []
theorem ext_verified_A20100084929_0 : checkExtParaRefsTo DkLaw.D.A20100084929.law extRefs_A20100084929_0 = expectedExtFaults_A20100084929_0 := by decide +kernel

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 42, stk. 4", "A20140045929", "5", 1⟩, ⟨"§ 42, stk. 4", "A20140045929", "5", 2⟩, ⟨"§ 42, stk. 4", "A20140045929", "9 a", 0⟩, ⟨"§ 42, stk. 4", "A20140045929", "9 b", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 12, stk. 4", "A20160117829", "16", 1⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20230069029", "8", 0⟩, ⟨"§ 12, stk. 2", "A20230069029", "13", 0⟩, ⟨"§ 12, stk. 2", "A20230069029", "26", 0⟩, ⟨"§ 12, stk. 2", "A20230069029", "28", 0⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

def extRefs_A20240011629_0 : List ExtParaRef := [⟨"§ 26", "A20240011629", "14 a", 1⟩]
def expectedExtFaults_A20240011629_0 : List ParaFault := []
theorem ext_verified_A20240011629_0 : checkExtParaRefsTo DkLaw.D.A20240011629.law extRefs_A20240011629_0 = expectedExtFaults_A20240011629_0 := by decide +kernel

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 18", "A20240043529", "106", 1⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20240057229", "35", 1⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20240092729", "50", 0⟩, ⟨"§ 12, stk. 1", "A20240092729", "65", 1⟩, ⟨"§ 12, stk. 1", "A20240092729", "65", 2⟩, ⟨"§ 12, stk. 1", "A20240092729", "65", 3⟩, ⟨"§ 12, stk. 1", "A20240092729", "65 b", 1⟩, ⟨"§ 12, stk. 2", "A20240092729", "20", 0⟩, ⟨"§ 12, stk. 2", "A20240092729", "22", 0⟩, ⟨"§ 12, stk. 2", "A20240092729", "26 a", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 18", "A20240105029", "70", 1⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

end DkLaw.C.A20240131429
