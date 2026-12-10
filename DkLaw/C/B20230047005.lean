import DkLaw.Basic
import DkLaw.D.A20070078729
import DkLaw.D.A20070079029
import DkLaw.D.A20070079129
import DkLaw.D.A20170001929
import DkLaw.D.A20180106929
import DkLaw.D.A20200011429
import DkLaw.D.A20240057229
import DkLaw.D.A20240103129

namespace DkLaw.C.B20230047005
open DkLaw

def extRefs_A20070078729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20070078729", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20070078729", "5", 2⟩]
def expectedExtFaults_A20070078729_0 : List ParaFault := []
theorem ext_verified_A20070078729_0 : checkExtParaRefsTo DkLaw.D.A20070078729.law extRefs_A20070078729_0 = expectedExtFaults_A20070078729_0 := by decide +kernel

def extRefs_A20070079029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20070079029", "13 a", 0⟩]
def expectedExtFaults_A20070079029_0 : List ParaFault := []
theorem ext_verified_A20070079029_0 : checkExtParaRefsTo DkLaw.D.A20070079029.law extRefs_A20070079029_0 = expectedExtFaults_A20070079029_0 := by decide +kernel

def extRefs_A20070079129_0 : List ExtParaRef := [⟨"§ 5", "A20070079129", "3", 1⟩, ⟨"§ 5", "A20070079129", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20070079129", "6 a", 1⟩, ⟨"Indledning (hjemmel)", "A20070079129", "6 a", 2⟩]
def expectedExtFaults_A20070079129_0 : List ParaFault := []
theorem ext_verified_A20070079129_0 : checkExtParaRefsTo DkLaw.D.A20070079129.law extRefs_A20070079129_0 = expectedExtFaults_A20070079129_0 := by decide +kernel

def extRefs_A20170001929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170001929", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20170001929", "11", 3⟩]
def expectedExtFaults_A20170001929_0 : List ParaFault := []
theorem ext_verified_A20170001929_0 : checkExtParaRefsTo DkLaw.D.A20170001929.law extRefs_A20170001929_0 = expectedExtFaults_A20170001929_0 := by decide +kernel

def extRefs_A20180106929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20180106929", "25", 1⟩, ⟨"Indledning (hjemmel)", "A20180106929", "25", 2⟩]
def expectedExtFaults_A20180106929_0 : List ParaFault := []
theorem ext_verified_A20180106929_0 : checkExtParaRefsTo DkLaw.D.A20180106929.law extRefs_A20180106929_0 = expectedExtFaults_A20180106929_0 := by decide +kernel

def extRefs_A20200011429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200011429", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20200011429", "11", 3⟩]
def expectedExtFaults_A20200011429_0 : List ParaFault := []
theorem ext_verified_A20200011429_0 : checkExtParaRefsTo DkLaw.D.A20200011429.law extRefs_A20200011429_0 = expectedExtFaults_A20200011429_0 := by decide +kernel

def extRefs_A20240057229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240057229", "52", 3⟩, ⟨"Indledning (hjemmel)", "A20240057229", "52", 4⟩]
def expectedExtFaults_A20240057229_0 : List ParaFault := []
theorem ext_verified_A20240057229_0 : checkExtParaRefsTo DkLaw.D.A20240057229.law extRefs_A20240057229_0 = expectedExtFaults_A20240057229_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 6", "A20240103129", "9", 1⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

end DkLaw.C.B20230047005
